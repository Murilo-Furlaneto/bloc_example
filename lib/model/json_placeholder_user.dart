// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:bloc_example/model/address.dart';

class JsonPlaceholderUser {
  final int id;
  final String name;
  final String username;
  final Address address;
  
  const JsonPlaceholderUser({
    required this.id,
    required this.name,
    required this.username,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'username': username,
      'address': address.toMap(),
    };
  }

  factory JsonPlaceholderUser.fromMap(Map<String, dynamic> map) {
    return JsonPlaceholderUser(
      id: map['id'] as int,
      name: map['name'] as String,
      username: map['username'] as String,
      address: Address.fromMap(map['address'] as Map<String,dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory JsonPlaceholderUser.fromJson(String source) => JsonPlaceholderUser.fromMap(json.decode(source) as Map<String, dynamic>);
}
