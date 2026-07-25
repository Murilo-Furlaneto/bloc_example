import '../model/task_model.dart';

class TaskRepository {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      title: 'Estudar Flutter',
      isDone: false,
    ),
    TaskModel(
      id: '2',
      title: 'Implementar Bloc',
      isDone: true,
    ),
    TaskModel(
      id: '3',
      title: 'Criar tela de tarefas',
      isDone: false,
    ),
    TaskModel(
      id: '4',
      title: 'Adicionar persistência',
      isDone: false,
    ),
    TaskModel(
      id: '5',
      title: 'Escrever testes',
      isDone: true,
    ),
  ];

  Future<List<TaskModel>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 500));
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
    if (index != -1) {
      _tasks[index] = task;
    }
  }
}