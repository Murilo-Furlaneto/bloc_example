import 'package:bloc_example/bloc/task_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/task_model.dart';
import '../repository/task_repository.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repo;

  TaskBloc({required this.repo}) : super(const TaskState.loading()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddNewTaskEvent>(_onAddNewTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<RemoveTaskEvent>(_onRemoveTask);
  }

  Future<void> _onLoadTasks(LoadTasksEvent event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final tasks = await repo.fetchTasks();
      emit(TaskState.success(tasks));
    } catch (e) {
      emit(TaskState.error(e.toString()));
    }
  }

  Future<void> _onAddNewTask(AddNewTaskEvent event, Emitter<TaskState> emit) async {
    try {
      final newTask = TaskModel(
        id: DateTime.now().toIso8601String(),
        title: event.description,
      );
      await repo.addTask(newTask);
      final tasks = await repo.fetchTasks();
      emit(TaskState.success(tasks));
    } catch (e) {
      emit(TaskState.error(e.toString()));
    }
  }

  Future<void> _onUpdateTask(UpdateTaskEvent event, Emitter<TaskState> emit) async {
    try {
      await repo.updateTask(event.task);
      final tasks = await repo.fetchTasks();
      emit(TaskState.success(tasks));
    } catch (e) {
      emit(TaskState.error(e.toString()));
    }
  }

  Future<void> _onRemoveTask(RemoveTaskEvent event, Emitter<TaskState> emit) async {
    try {
      await repo.deleteTask(event.task.id);
      final tasks = await repo.fetchTasks();
      emit(TaskState.success(tasks));
    } catch (e) {
      emit(TaskState.error(e.toString()));
    }
  }
}
