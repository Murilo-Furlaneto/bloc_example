import 'package:bloc_example/model/task_model.dart';

sealed class TaskState{}

class TaskInitialState extends TaskState {
   final List<TaskModel> tasks;
  TaskInitialState(this.tasks);
}

class TaskStateLoading extends TaskState {}

class TaskStateData extends TaskState {
  final List<TaskModel> tasks;

  TaskStateData(this.tasks);
}

class TaskStateError extends TaskState {
  final String message;

  TaskStateError(this.message);
}