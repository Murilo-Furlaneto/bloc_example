import 'dart:developer';

import 'package:bloc_example/bloc/json_placeholder_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:bloc_example/model/json_placeholder_posts.dart';
import 'package:bloc_example/model/json_placeholder_todo.dart';
import 'package:bloc_example/model/json_placeholder_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JsonPlaceholderUserPage extends StatelessWidget {
  const JsonPlaceholderUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User'), centerTitle: true),
      body:
          BlocSelector<
            JsonPlaceholderBloc,
            JsonPlaceholderState,
            List<JsonPlaceholderUser>
          >(
            selector: (state) {
              return state.maybeWhen(
                orElse: () => [],
             loaded: (data) => data.whereType<JsonPlaceholderUser>().toList(),
              );
            },
            builder: (BuildContext context, List<JsonPlaceholderUser> users) {
              return ListView.builder(
                shrinkWrap: true,
                itemCount: users.length,
                itemBuilder: (context, index) {
                  log("Construindo item $index: ${users[index]}");
                  final user = users[index];
                  return ListTile(
                    title: Text(user.name),
                    subtitle: Text(user.username),
                  );
                },
              );
            },
          ),
    );
  }
}
