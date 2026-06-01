import 'package:bloc_example/model/products.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_event.freezed.dart';

@freezed
abstract class CartEvent with _$CartEvent {
  const factory CartEvent.addProduct(Products product) = CartEventAddProduct;
  const factory CartEvent.removeProduct(Products product) = CartEventRemoveProduct;
  const  factory CartEvent.updateProduct(Products product) = CartEventUpdateProduct;
  const  factory CartEvent.clearCart() = CartEventClearCart;
  const  factory CartEvent.calculateTotal() = CartEventCalculateTotal;
  const  factory CartEvent.loadCart() = CartEventLoadCart;  

}