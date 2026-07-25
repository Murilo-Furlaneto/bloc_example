import 'dart:async';

import 'package:bloc_example/bloc/json_placeholder_bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_event.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JsonPlaceholderPostsSearchPage extends StatefulWidget {
  const JsonPlaceholderPostsSearchPage({super.key});

  @override
  State<JsonPlaceholderPostsSearchPage> createState() =>
      _JsonPlaceholderPostsSearchPageState();
}

class _JsonPlaceholderPostsSearchPageState
    extends State<JsonPlaceholderPostsSearchPage> {
  Timer? _debounce;

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final text = query.trim();

      if(text.isEmpty) return;
      
      context.read<JsonPlaceholderBloc>().add(
        JsonPlaceholderEvent.searchPosts(query),
      );
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                labelText: "Search Posts",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: BlocBuilder<JsonPlaceholderBloc, JsonPlaceholderState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: Text("Type something...")),

                  loading: () =>
                      const Center(child: CircularProgressIndicator()),

                  loaded: (posts) {
                    if (posts.isEmpty) {
                      return const Center(child: Text("No posts found"));
                    }

                    return ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (_, index) {
                        final post = posts[index];

                        return ListTile(
                          title: Text(post.title),
                          subtitle: Text(post.body),
                        );
                      },
                    );
                  },

                  error: (message) => Center(child: Text(message)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
