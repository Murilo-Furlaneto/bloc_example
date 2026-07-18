import 'package:bloc_example/model/task_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_event.freezed.dart';

@freezed
class TaskEvent with _$TaskEvent {
  const factory TaskEvent.loadTasks() = LoadTasksEvent;
  const factory TaskEvent.addNewTask(String description) = AddNewTaskEvent;
  const factory TaskEvent.updateTask(TaskModel task) = UpdateTaskEvent;
  const factory TaskEvent.removeTask(TaskModel task) = RemoveTaskEvent;
}
