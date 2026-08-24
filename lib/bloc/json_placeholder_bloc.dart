import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_example/bloc/json_placeholder_event.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:bloc_example/bloc/transformers/debounce_restartable.dart';
import 'package:bloc_example/repository/json_placeholder_repository.dart';
import 'package:logger/logger.dart';

class JsonPlaceholderBloc
    extends Bloc<JsonPlaceholderEvent, JsonPlaceholderState> {
  final JsonPlaceholderRepository repository;
  final Logger _logger = Logger();

  JsonPlaceholderBloc({
    required this.repository,
  }) : super(const JsonPlaceholderState.initial()) {
    on<FetchPosts>(_onFetchPosts, transformer: restartable());
    on<FetchUsers>(_onFetchUsers, transformer: restartable());
    on<FetchComments>(_onFetchComments, transformer: restartable());
    on<FetchTodos>(_onFetchTodos, transformer: restartable());
    on<SearchPosts>(_onSearchPosts, transformer: debounceRestartable(Duration(milliseconds: 500)));
  }

  Future<void> _onFetchPosts(
      FetchPosts event, Emitter<JsonPlaceholderState> emit) async {
    _logger.i('Fetching posts...');
    emit(const JsonPlaceholderState.loading());
    try {
      final posts = await repository.fetchPosts();
      emit(JsonPlaceholderState.loaded(posts));
    } catch (e) {
      _logger.e('Error fetching posts: $e');
      emit(JsonPlaceholderState.error(e.toString()));
    }
  }

  Future<void> _onFetchUsers(
      FetchUsers event, Emitter<JsonPlaceholderState> emit) async {
    _logger.i('Fetching users...');
    emit(const JsonPlaceholderState.loading());
    try {
      final users = await repository.fetchUsers();
      emit(JsonPlaceholderState.loaded(users));
    } catch (e) {
      _logger.e('Error fetching users: $e');
      emit(JsonPlaceholderState.error(e.toString()));
    }
  }

  Future<void> _onFetchComments(
      FetchComments event, Emitter<JsonPlaceholderState> emit) async {
    _logger.i('Fetching comments...');
    emit(const JsonPlaceholderState.loading());
    try {
      final comments = await repository.fetchComments();
      emit(JsonPlaceholderState.loaded(comments));
    } catch (e) {
      _logger.e('Error fetching comments: $e');
      emit(JsonPlaceholderState.error(e.toString()));
    }
  }

  Future<void> _onFetchTodos(
      FetchTodos event, Emitter<JsonPlaceholderState> emit) async {
    _logger.i('Fetching todos...');
    emit(const JsonPlaceholderState.loading());
    try {
      final todos = await repository.fetchTodos();
      emit(JsonPlaceholderState.loaded(todos));
    } catch (e) {
      _logger.e('Error fetching todos: $e');
      emit(JsonPlaceholderState.error(e.toString()));
    }
  }

  Future<void> _onSearchPosts(
      SearchPosts event, Emitter<JsonPlaceholderState> emit) async {
    _logger.i('Searching posts with query: ${event.query}');
    emit(const JsonPlaceholderState.loading());
    try {
      final searchResults = await repository.searchPosts(event.query);
      emit(JsonPlaceholderState.loaded(searchResults));
    } catch (e) {
      _logger.e('Error searching posts: $e');
      emit(JsonPlaceholderState.error(e.toString()));
    }
  }
}
