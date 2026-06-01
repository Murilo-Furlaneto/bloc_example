class JsonPlaceholderComments {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  JsonPlaceholderComments({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory JsonPlaceholderComments.fromJson(Map<String, dynamic> json) {
    return JsonPlaceholderComments(
      postId: json['postId'],
      id: json['id'],
      name: json['name'],
      email: json['email'],
      body: json['body'],
    );
  }
}