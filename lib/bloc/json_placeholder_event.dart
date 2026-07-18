import 'package:freezed_annotation/freezed_annotation.dart';

part 'json_placeholder_event.freezed.dart';

@freezed
abstract class JsonPlaceholderEvent with _$JsonPlaceholderEvent {
  const factory JsonPlaceholderEvent.fetchPosts() = FetchPosts;
  const factory JsonPlaceholderEvent.fetchUsers() = FetchUsers;
  const factory JsonPlaceholderEvent.fetchComments() = FetchComments;
  const factory JsonPlaceholderEvent.fetchTodos() = FetchTodos;
  const factory JsonPlaceholderEvent.searchPosts(String query) = SearchPosts;
}