import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first

class JsonPlaceholderPosts {
  final int userId;
  final int id;
  final String title;
  final String body;
  
  const JsonPlaceholderPosts({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  factory JsonPlaceholderPosts.fromMap(Map<String, dynamic> map) {
    return JsonPlaceholderPosts(
      userId: map['userId'] as int,
      id: map['id'] as int,
      title: map['title'] as String,
      body: map['body'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory JsonPlaceholderPosts.fromJson(String source) => JsonPlaceholderPosts.fromMap(json.decode(source) as Map<String, dynamic>);
}
