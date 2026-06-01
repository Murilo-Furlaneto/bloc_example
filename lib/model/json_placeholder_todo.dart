class JsonPlaceholderTodo {
  final int UserId;
  final int id;
  final String title;
  final bool completed;

  const JsonPlaceholderTodo({
    required this.UserId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory JsonPlaceholderTodo.fromJson(Map<String, dynamic> json) => JsonPlaceholderTodo(
    UserId: json["userId"],
    id: json["id"],
    title: json["title"],
    completed: json["completed"],
  );

  Map<String, dynamic> toJson() => {
    "userId": UserId,
    "id": id,
    "title": title,
    "completed": completed,
  };

}