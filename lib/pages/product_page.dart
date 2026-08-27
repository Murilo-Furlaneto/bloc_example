import 'package:bloc_example/bloc/cart_bloc.dart';
import 'package:bloc_example/bloc/cart_event.dart';
import 'package:bloc_example/bloc/cart_state.dart';
import 'package:bloc_example/bloc/products_bloc.dart';
import 'package:bloc_example/bloc/products_event.dart';
import 'package:bloc_example/bloc/products_state.dart';
import 'package:bloc_example/model/products.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

class ProductsPage extends StatelessWidget {
   ProductsPage({super.key});
  final _logger = Logger();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Produtos')),
      floatingActionButton: BlocSelector<CartBloc, CartState, double>(
        bloc: context.read<CartBloc>(),
          selector: (state) {
          return state.maybeWhen(
            loaded: (items, totalPrice) => totalPrice,
            orElse: () => 0.0,
          );
          }, builder: (context, totalPrice){
      return totalPrice > 0.0 ?
      FloatingActionButton.extended(
          onPressed: (){},
          label: Text('Total: R\$ ${totalPrice.toStringAsFixed(2)}'))
          : const SizedBox.shrink();
      }),
      body: BlocListener<ProductsBloc, ProductsState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Erro: $error'), backgroundColor: Colors.red),
              );
            },
          );
        },
        child: BlocBuilder<ProductsBloc, ProductsState>(

          builder: (context, state) {
            return state.maybeWhen(
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (products) => RefreshIndicator(
                onRefresh: () async {
                  context.read<ProductsBloc>().add(const ProductsEvent.fetchProducts());
                  await context.read<ProductsBloc>().stream.firstWhere(
                        (state) => state.maybeWhen(loading: () => false, orElse: () => true),
                      );
                },
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Pesquisar produto...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                        onChanged: (value) {
                          context.read<ProductsBloc>().add(ProductsEvent.searchProducts(value));
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Card(
                            elevation: 4,
                            margin: const EdgeInsets.only(bottom: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                  const SizedBox(height: 12),
                                  BlocSelector<CartBloc, CartState, bool>(
                                    selector: (state) {
                                      return state.maybeWhen(
                                        loaded: (items, totalPrice) => items.any((p) => p.id == product.id),
                                        orElse: () => false,
                                      );
                                    },
                                    builder: (context, isInCart) {
                                      return ElevatedButton.icon(
                                        onPressed: isInCart
                                            ? null
                                            : () {
                                                _logger.i('Produto selecionado: ${product.name}');
                                                context.read<CartBloc>().add(CartEventAddProduct(product));

                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text('${product.name} adicionado ao carrinho'),
                                                  ),
                                                );
                                              },
                                        icon: Icon(isInCart ? Icons.check : Icons.shopping_cart),
                                        label: Text(isInCart ? "No Carrinho" : 'Adicionar ao carrinho'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isInCart ? Colors.grey : null,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              orElse: () => const Center(child: Text('Nenhum produto encontrado')),
            );
          },
        ),
      ),
    );
  }
}
