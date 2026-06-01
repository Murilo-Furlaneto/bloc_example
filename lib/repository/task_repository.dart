import 'package:bloc_example/model/task_model.dart';
import 'package:logger/logger.dart';

class TaskRepository {
  final Logger _logger = Logger();

  final List<TaskModel> mockTasks = [
    const TaskModel(
      id: 1,
      description: 'Estudar Flutter por 1 hora',
      isDone: false,
    ),
    const TaskModel(
      id: 2,
      description: 'Implementar tela de login',
      isDone: true,
    ),
    const TaskModel(
      id: 3,
      description: 'Criar widget reutilizável de botão',
      isDone: false,
    ),
    const TaskModel(
      id: 4,
      description: 'Configurar tema dark mode',
      isDone: true,
    ),
    const TaskModel(
      id: 5,
      description: 'Consumir API de usuários',
      isDone: false,
    ),
    const TaskModel(
      id: 6,
      description: 'Adicionar validação de formulário',
      isDone: true,
    ),
    const TaskModel(
      id: 7,
      description: 'Refatorar arquitetura do projeto',
      isDone: false,
    ),
    const TaskModel(
      id: 8,
      description: 'Escrever testes unitários',
      isDone: false,
    ),
    const TaskModel(
      id: 9,
      description: 'Corrigir bug na navegação',
      isDone: true,
    ),
    const TaskModel(
      id: 10,
      description: 'Atualizar dependências do projeto',
      isDone: false,
    ),
    const TaskModel(
      id: 11,
      description: 'Criar componente de loading',
      isDone: true,
    ),
    const TaskModel(
      id: 12,
      description: 'Implementar autenticação JWT',
      isDone: false,
    ),
    const TaskModel(
      id: 13,
      description: 'Documentar endpoints da API',
      isDone: true,
    ),
    const TaskModel(
      id: 14,
      description: 'Melhorar responsividade da interface',
      isDone: false,
    ),
    const TaskModel(
      id: 15,
      description: 'Criar tela de perfil do usuário',
      isDone: true,
    ),
    const TaskModel(
      id: 16,
      description: 'Adicionar paginação na lista',
      isDone: false,
    ),
    const TaskModel(
      id: 17,
      description: 'Otimizar performance do app',
      isDone: true,
    ),
    const TaskModel(
      id: 18,
      description: 'Implementar cache local',
      isDone: false,
    ),
    const TaskModel(
      id: 19,
      description: 'Criar snackbar personalizada',
      isDone: true,
    ),
    const TaskModel(
      id: 20,
      description: 'Adicionar animações de transição',
      isDone: false,
    ),
    const TaskModel(
      id: 21,
      description: 'Integrar Firebase Analytics',
      isDone: false,
    ),
    const TaskModel(
      id: 22,
      description: 'Criar ícones personalizados',
      isDone: true,
    ),
    const TaskModel(
      id: 23,
      description: 'Configurar CI/CD no GitHub Actions',
      isDone: false,
    ),
    const TaskModel(
      id: 24,
      description: 'Implementar busca por tarefas',
      isDone: true,
    ),
    const TaskModel(
      id: 25,
      description: 'Criar filtro de tarefas concluídas',
      isDone: false,
    ),
    const TaskModel(
      id: 26,
      description: 'Adicionar suporte multilíngue',
      isDone: false,
    ),
    const TaskModel(
      id: 27,
      description: 'Melhorar acessibilidade do app',
      isDone: true,
    ),
    const TaskModel(
      id: 28,
      description: 'Criar onboarding inicial',
      isDone: false,
    ),
    const TaskModel(
      id: 29,
      description: 'Integrar push notifications',
      isDone: true,
    ),
    const TaskModel(
      id: 30,
      description: 'Criar modal de confirmação',
      isDone: false,
    ),
    const TaskModel(
      id: 31,
      description: 'Implementar logout automático',
      isDone: true,
    ),
    const TaskModel(
      id: 32,
      description: 'Adicionar avatar do usuário',
      isDone: false,
    ),
    const TaskModel(
      id: 33,
      description: 'Criar splash screen personalizada',
      isDone: true,
    ),
    const TaskModel(
      id: 34,
      description: 'Implementar refresh pull-to-refresh',
      isDone: false,
    ),
    const TaskModel(
      id: 35,
      description: 'Separar widgets em módulos',
      isDone: true,
    ),
  ];

  void addTask(TaskModel task) {
    _logger.i('Adding task: ${task.description}');
    mockTasks.add(task);
  }

  void updateTask(TaskModel task) {
    _logger.i('Updating task: ${task.id}');
    final index = mockTasks.indexWhere((t) => t.id == task.id);

    if (index != -1) {
      mockTasks[index] = task;
      _logger.i('Task updated successfully');
    } else {
      _logger.e('Task not found: ${task.id}');
      throw Exception('Task not found');
    }
  }

  void removeTask(TaskModel task) {
    _logger.i('Removing task: ${task.id}');
    final exists = mockTasks.any((t) => t.id == task.id);

    if (exists) {
      mockTasks.removeWhere((t) => t.id == task.id);
      _logger.i('Task removed successfully');
    } else {
      _logger.e('Task not found: ${task.id}');
      throw Exception('Task not found');
    }
  }

  Future<List<TaskModel>> loadTasks() async {
    _logger.i('Loading tasks...');
    await Future.delayed(const Duration(seconds: 1));
    _logger.i('Loaded ${mockTasks.length} tasks');
    return mockTasks;
  }
}
