import 'dart:convert';
import 'package:bloc_example/utils/log/app_logger.dart';
import 'package:http/http.dart' as http;
import 'package:bloc_example/model/products.dart';

class ProductRepository {
  final AppLogger _logger = AppLogger();
  final String _baseUrl = 'https://jsonlint.com/datasets/mock-products.json';
  final List<Products> _products = [];

  Future<List<Products>> fetchProducts() async {
    _logger.i('Fetching products from $_baseUrl');

    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(response.body);

        final List<dynamic> productsJson = json['products'];

        _logger.i('Successfully fetched ${productsJson.length} products');
        _products.addAll(productsJson.map((e) => Products.fromMap(e)).toList());
        return productsJson.map((e) => Products.fromMap(e)).toList();
      }

      _logger.e('Failed to load products. Status code: ${response.statusCode}');

      throw Exception('Failed to load products');
    } catch (e,s) {
      _logger.e('Error fetching products',e,s);
      rethrow;
    }
  }

  Future<List<Products>> searchProducts(String query) async {
    _logger.i('Searching products with query: $query');
    try{
      final filteredProducts = _products.where((product) => product.name.toLowerCase().contains(query.toLowerCase())).toList();
      _logger.i('Found ${filteredProducts.length} products matching the query');
      return filteredProducts;
    }catch(e,s){
      _logger.e('Error searching products',e,s);
      rethrow;
    }
  }
}
