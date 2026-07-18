import 'package:bloc_example/bloc/json_placeholder_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JsonPlaceholderPostsPage extends StatelessWidget {
  const JsonPlaceholderPostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts'), centerTitle: true),
      body: BlocListener<JsonPlaceholderBloc, JsonPlaceholderState>(
        listenWhen: (previous, current) => current.maybeWhen(
          orElse: () => false,
          error: (_) => true,
        ),
        listener: (BuildContext context, state) {
          state.maybeWhen(
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: $message')),
              );
            },
            loaded: (data) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Posts loaded successfully!')),
              );
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<JsonPlaceholderBloc, JsonPlaceholderState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (data) {
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final post = data[index];
                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text(post.body),
                    );
                  },
                );
              },
              error: (message) => Center(child: Text(message)),
              orElse: () => const Center(child: Text('Nenhum dado')),
            );
          },
        ),
      ),
    );
  }
}
