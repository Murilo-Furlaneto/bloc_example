import 'package:bloc_example/bloc/json_placeholder_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:bloc_example/model/json_placeholder_posts.dart';
import 'package:bloc_example/model/json_placeholder_todo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JsonPlaceholderPostsPage extends StatelessWidget {
  const JsonPlaceholderPostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts'), centerTitle: true),
      body:
          BlocSelector<
            JsonPlaceholderBloc,
            JsonPlaceholderState,
            List<JsonPlaceholderPosts>
          >(
            selector: (state) {
              return state.maybeWhen(
                orElse: () => [],
             loaded: (data) => data.whereType<JsonPlaceholderPosts>().toList(),
              );
            },
            builder: (BuildContext context, List<JsonPlaceholderPosts> todos) {
              return ListView.builder(
                shrinkWrap: true,
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index];
                  return ListTile(
                    title: Text(todo.title),
                    subtitle: Text('Body: ${todo.body}'),
                  );
                },
              );
            },
          ),
    );
  }
}
