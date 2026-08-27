import 'package:freezed_annotation/freezed_annotation.dart';

part 'products_event.freezed.dart';

@freezed
abstract class ProductsEvent with _$ProductsEvent {
  const factory ProductsEvent.fetchProducts() = ProductsEventFetchProducts;
  const factory ProductsEvent.searchProducts(String query) = ProductsEventSearchProducts;
}