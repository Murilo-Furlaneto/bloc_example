import 'package:bloc_example/bloc/task_bloc.dart';
import 'package:bloc_example/bloc/task_event.dart';
import 'package:bloc_example/bloc/task_state.dart';
import 'package:flutter/material.dart';
import 'package:bloc_example/model/task_model.dart';
import 'package:bloc_example/repository/task_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  void initState() {
    super.initState();

    context.read<TaskBloc>().add(LoadTasksEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tasks'), centerTitle: true),
      body: BlocBuilder<TaskBloc, TaskState>(
        bloc: context.read<TaskBloc>(),
        builder: (BuildContext context, TaskState state) {
          if (state is TaskStateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskStateData) {
            final tasks = state.tasks;
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  title: Text(task.description),
                  trailing: Checkbox(
                    value: task.isDone,
                    onChanged: (value) {
                      context.read<TaskBloc>().add(
                        UpdateTaskEvent(task.copyWith(isDone: value)),
                      );
                    },
                  ),
                  onLongPress: () {
                    context.read<TaskBloc>().add(RemoveTaskEvent(task));
                  },
                );
              },
            );
          } else if (state is TaskStateError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
