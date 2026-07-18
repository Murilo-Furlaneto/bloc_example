import 'package:bloc_example/bloc/task_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_state.dart';

class TaskPage extends StatelessWidget {
  TaskPage({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Digite uma nova tarefa...',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        if (_controller.text.isNotEmpty) {
                          context
                              .read<TaskBloc>()
                              .add(AddNewTaskEvent(_controller.text));
                          _controller.clear();
                        }
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: state.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (tasks) => tasks.isEmpty
                      ? const Center(child: Text('Nenhuma tarefa encontrada.'))
                      : ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return ListTile(
                              leading: Checkbox(
                                value: task.isDone,
                                onChanged: (value) {
                                  context.read<TaskBloc>().add(
                                        UpdateTaskEvent(
                                          task.copyWith(isDone: value ?? false),
                                        ),
                                      );
                                },
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => context
                                    .read<TaskBloc>()
                                    .add(RemoveTaskEvent(task)),
                              ),
                            );
                          },
                        ),
                  error: (errorMessage) => Center(
                    child: Text(
                      'Erro: $errorMessage',
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<TaskBloc>().add(const LoadTasksEvent()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
