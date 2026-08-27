import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/products_event.dart';
import 'package:bloc_example/bloc/products_state.dart';
import 'package:bloc_example/model/products.dart';
import 'package:bloc_example/repository/product_repository.dart';
import 'package:logger/logger.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductRepository _repository;
  final Logger _logger = Logger();
  List<Products> _allProducts = [];

  ProductsBloc({required ProductRepository repository})
      : _repository = repository,
        super(const ProductsState.initial()) {
    on<ProductsEventFetchProducts>(_fetchProducts);
    on<ProductsEventSearchProducts>(_searchProducts);
  }

  Future<void> _fetchProducts(
    ProductsEventFetchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    _logger.i('Fetching products...');
    emit(const ProductsState.loading());

    try {
      final products = await _repository.fetchProducts();
      _allProducts = products;
      emit(ProductsState.loaded(products));
    } catch (e, s) {
      _logger.e('Error fetching products', error: e, stackTrace: s);
      emit(ProductsState.error(e.toString()));
    }
  }

  Future<void> _searchProducts(
    ProductsEventSearchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(ProductsState.loaded(_allProducts));
      return;
    }

    final filtered = _allProducts.where((product) {
      return product.name.toLowerCase().contains(event.query.toLowerCase());
    }).toList();

    emit(ProductsState.loaded(filtered));
  }
}
