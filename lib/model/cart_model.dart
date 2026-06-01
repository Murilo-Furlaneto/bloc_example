// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:bloc_example/model/products.dart';

class CartModel {
  final List<Products> products;
  final int quantity;
  final double total;
 
 const CartModel({
    required this.products,
    required this.quantity,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'products': products.map((x) => x.toMap()).toList(),
      'quantity': quantity,
      'total': total,
    };
  }

  factory CartModel.fromMap(Map<String, dynamic> map) {
    return CartModel(
      products: List<Products>.from((map['products'] as List<int>).map<Products>((x) => Products.fromMap(x as Map<String,dynamic>),),),
      quantity: map['quantity'] as int,
      total: map['total'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory CartModel.fromJson(String source) => CartModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
