import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/products_event.dart';
import 'package:bloc_example/bloc/products_state.dart';
import 'package:bloc_example/repository/product_repository.dart';
import 'package:logger/logger.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductRepository _repository;
  final Logger _logger = Logger();

  ProductsBloc({required ProductRepository repository})
      : _repository = repository,
        super(const ProductsState.initial()) {
    on<ProductsEventFetchProducts>(_fetchProducts);
  }

  Future<void> _fetchProducts(
    ProductsEventFetchProducts event,
    Emitter<ProductsState> emit,
  ) async {
    _logger.i('Fetching products...');
    emit(const ProductsState.loading());

    try {
      final products = await _repository.fetchProducts();
      emit(ProductsState.loaded(products));
    } catch (e, s) {
      _logger.e('Error fetching products', error: e, stackTrace: s);
      emit(ProductsState.error(e.toString()));
    }
  }
}
