import '../model/task_model.dart';

// lib/repository/task_repository.dart
class TaskRepository {
  // Simulando um banco de dados na memória
  final List<TaskModel> _tasks = [];

  Future<List<TaskModel>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Retornamos uma CÓPIA da lista para garantir imutabilidade no Bloc
    return List.unmodifiable(_tasks);
  }

  Future<void> addTask(TaskModel task) async {
    _tasks.add(task);
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
  }
  
  Future<void> updateTask(TaskModel task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) _tasks[index] = task;
  }
}
