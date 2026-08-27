import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/cart_event.dart';
import 'package:bloc_example/bloc/cart_state.dart';
import 'package:bloc_example/model/products.dart';
import 'package:logger/logger.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<Products> _products = [];
  final Logger _logger = Logger();

  CartBloc() : super(CartState.initial()) {
    on<CartEventAddProduct>(_addProduct);
    on<CartEventRemoveProduct>(_removeProduct);
    on<CartEventClearCart>(_clearCart);
    on<CartEventUpdateProduct>(_updateProduct);
    on<CartEventLoadCart>(_loadCart);
  }

  Future<void> _loadCart(
    CartEventLoadCart event,
    Emitter<CartState> emit,
  ) async {
    _logger.i('Loading cart');
    emit(CartState.loaded(_getProducts(),getTotalPrice()));
  }

  Future<void> _addProduct(
    CartEventAddProduct event,
    Emitter<CartState> emit,
  ) async {
    _logger.i('Adding product to cart: ${event.product.name}');
    _products.add(event.product);
    emit(CartState.loaded(_getProducts(),getTotalPrice()));
  }

  Future<void> _removeProduct(
    CartEventRemoveProduct event,
    Emitter<CartState> emit,
  ) async {
    _logger.i('Removing product from cart: ${event.product.name}');
    final index = _products.indexWhere((p) => p.id == event.product.id);

    if (index != -1) {
      _products.removeAt(index);
    }
    emit(CartState.loaded(_getProducts(),getTotalPrice()));
  }

  Future<void> _clearCart(
    CartEventClearCart event,
    Emitter<CartState> emit,
  ) async {
    _logger.i('Clearing cart');
    _products.clear();
    emit(const CartState.loaded([], 0.0));
  }

  Future<void> _updateProduct(
    CartEventUpdateProduct event,
    Emitter<CartState> emit,
  ) async {
    _logger.i('Updating product in cart: ${event.product.name}');
    final index = _products.indexWhere((p) => p.id == event.product.id);
    if (index != -1) {
      _products[index] = event.product;
      emit(CartState.loaded(_getProducts(),getTotalPrice()));
    }
  }

  List<Products> _getProducts()  {
    return List.from(_products);
  }

  bool containsInCart(Products product) {
    return _products.contains(product);

  }

  double getTotalPrice() {
    return _products.fold(0.0, (sum, product) => sum + product.price);
  }
}
