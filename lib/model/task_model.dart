import 'package:equatable/equatable.dart';

class TaskModel extends Equatable {
  final int id;
  final String description;
  final bool isDone;

  const TaskModel({required this.description, required this.isDone, required this.id});

  @override
  List<Object> get props => [description, isDone, id];

  TaskModel copyWith({String? description, bool? isDone, int? id}) {
    return TaskModel(
      description: description ?? this.description,
      isDone: isDone ?? this.isDone, id: id ?? this.id,
    );
  }
}
