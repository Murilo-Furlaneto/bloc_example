import 'package:bloc_example/model/task_model.dart';

sealed class TaskEvent {}

class LoadTasksEvent extends TaskEvent {}

class AddnewTaskEvent extends TaskEvent {
  final String description;

  AddnewTaskEvent(this.description);
}

class UpdateTaskEvent extends TaskEvent {
  final TaskModel task;

  UpdateTaskEvent(this.task);
}

class RemoveTaskEvent extends TaskEvent {
  final TaskModel task;

  RemoveTaskEvent(this.task);
}