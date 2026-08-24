import 'package:bloc_example/bloc/cart_bloc.dart';
import 'package:bloc_example/bloc/cart_event.dart';
import 'package:bloc_example/bloc/products_bloc.dart';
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
      body: BlocSelector<ProductsBloc, ProductsState, bool>(
        selector: (state) {
          return state.maybeWhen(loading: () => true, orElse: () => false);
        },
        builder: (context, isLoading) {
          if (isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return BlocSelector<ProductsBloc, ProductsState, List<Products>>(
            selector: (state) {
              return state.maybeWhen(
                loaded: (data) => data,
                orElse: () => [],
                error: (error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Erro: $error'),
                    ),
                  );
                  return [];
                }
              );
            },
            builder: (context, products) {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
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

                          ElevatedButton.icon(
                            onPressed: () {
                              _logger.i('Produto selecionado: ${product.name}');
                              context
                                  .read<CartBloc>()
                                  .add(CartEventAddProduct(product));

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${product.name} adicionado ao carrinho',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.shopping_cart),
                            label: const Text('Adicionar ao carrinho'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
