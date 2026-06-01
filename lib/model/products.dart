import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class Products {
  final int id;
  final String name;
  final String sku;
  final double price;
  final String currency;
  final String category;
  final bool inStock;
  final double rating;
  final int reviews;
  
  const Products({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.currency,
    required this.category,
    required this.inStock,
    required this.rating,
    required this.reviews,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'sku': sku,
      'price': price,
      'currency': currency,
      'category': category,
      'inStock': inStock,
      'rating': rating,
      'reviews': reviews,
    };
  }

  factory Products.fromMap(Map<String, dynamic> map) {
    return Products(
      id: map['id'] as int,
      name: map['name'] as String,
      sku: map['sku'] as String,
      price: map['price'] as double,
      currency: map['currency'] as String,
      category: map['category'] as String,
      inStock: map['inStock'] as bool,
      rating: map['rating'] as double,
      reviews: map['reviews'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory Products.fromJson(String source) => Products.fromMap(json.decode(source) as Map<String, dynamic>);
}
