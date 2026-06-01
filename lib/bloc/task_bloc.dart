import 'package:bloc_example/bloc/task_event.dart';
import 'package:bloc_example/bloc/task_state.dart';
import 'package:bloc_example/model/task_model.dart';
import 'package:bloc_example/repository/task_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository taskRepository;
  final Logger _logger = Logger();

  TaskBloc({required this.taskRepository})
      : super(TaskInitialState([])) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddnewTaskEvent>(_onAddTask);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<RemoveTaskEvent>(_onRemoveTask);
  }

  Future<void> _onLoadTasks(LoadTasksEvent event, Emitter<TaskState> emit) async {
    _logger.i('Loading tasks...');
    emit(TaskStateLoading());
    try {
      final tasks = await taskRepository.loadTasks();
      emit(TaskStateData(tasks));
    } catch (e) {
      _logger.e('Error loading tasks: $e');
      emit(TaskStateError(e.toString()));
    }
  }

  Future<void> _onAddTask(AddnewTaskEvent event, Emitter<TaskState> emit) async {
    _logger.i('Adding task: ${event.description}');
    try {
      final task = TaskModel(
        id: DateTime.now().millisecondsSinceEpoch,
        description: event.description,
        isDone: false,
      );
      taskRepository.addTask(task);
      final tasks = await taskRepository.loadTasks();
      emit(TaskStateData(tasks));
    } catch (e) {
      _logger.e('Error adding task: $e');
      emit(TaskStateError(e.toString()));
    }
  }

  Future<void> _onUpdateTask(UpdateTaskEvent event, Emitter<TaskState> emit) async {
    _logger.i('Updating task: ${event.task.id}');
    try {
      taskRepository.updateTask(event.task);
      final tasks = await taskRepository.loadTasks();
      emit(TaskStateData(tasks));
    } catch (e) {
      _logger.e('Error updating task: $e');
      emit(TaskStateError(e.toString()));
    }
  }

  Future<void> _onRemoveTask(RemoveTaskEvent event, Emitter<TaskState> emit) async {
    _logger.i('Removing task: ${event.task.id}');
    try {
      taskRepository.removeTask(event.task);
      final tasks = await taskRepository.loadTasks();
      emit(TaskStateData(tasks));
    } catch (e) {
      _logger.e('Error removing task: $e');
      emit(TaskStateError(e.toString()));
    }
  }
}
