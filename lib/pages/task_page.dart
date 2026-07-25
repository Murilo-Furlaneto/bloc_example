import 'package:bloc_example/bloc/task_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_state.dart';
import '../repository/task_repository.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager Bugado')),
      body: BlocBuilder<TaskBloc, TaskState>(
        bloc: context.read<TaskBloc>(),
        builder: (context, state) {
          // Erro 1: UI decidindo lógica de loading
          return state.when(
            loading: () => Center(child: CircularProgressIndicator()),
            error: (errorMessage) =>
                Center(child: Text('Error: $errorMessage')),
            success: (tasks) => ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  title: Text(task.title),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () =>
                        context.read<TaskBloc>().add(RemoveTaskEvent(task)),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        // Erro 5: UI sabe demais sobre a lógica de 'fetch'
        onPressed: () => context.read<TaskBloc>().add(LoadTasksEvent()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
