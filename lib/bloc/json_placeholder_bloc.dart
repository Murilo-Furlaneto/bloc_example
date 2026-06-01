import 'package:bloc/bloc.dart';
import 'package:bloc_example/bloc/json_placeholder_event.dart';
import 'package:bloc_example/bloc/json_placeholder_state.dart';
import 'package:bloc_example/repository/json_placeholder_repository.dart';
import 'package:logger/logger.dart';

class JsonPlaceholderBloc
    extends Bloc<JsonPlaceholderEvent, JsonPlaceholderState> {
  final JsonPlaceholderRepository repository;
  final Logger _logger = Logger();

  JsonPlaceholderBloc({
    required this.repository,
  }) : super(const JsonPlaceholderState.initial()) {
    on<FetchPosts>(_onFetchPosts);
    on<FetchUsers>(_onFetchUsers);
    on<FetchComments>(_onFetchComments);
    on<FetchTodos>(_onFetchTodos);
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
}
