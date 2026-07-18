import 'dart:convert';
import 'package:bloc_example/model/json_placeholder_comments.dart';
import 'package:bloc_example/model/json_placeholder_posts.dart';
import 'package:bloc_example/model/json_placeholder_todo.dart';
import 'package:bloc_example/model/json_placeholder_user.dart';
import 'package:bloc_example/utils/log/app_logger.dart';
import 'package:http/http.dart' as http;

class JsonPlaceholderRepository {
  final AppLogger _logger = AppLogger();
  final String _urlBase = 'https://jsonplaceholder.typicode.com';
  final String _todos = '/todos';
  final String _users = '/users';
  final String _posts = '/posts';
  final String _comments = '/comments';

  Future<List<JsonPlaceholderTodo>> fetchTodos() async {
    _logger.i('Fetching todos from $_urlBase$_todos');
    try {
      final response = await http.get(Uri.parse(_urlBase + _todos));
      if (response.statusCode == 200) {
        final List<dynamic> json = jsonDecode(response.body);
        _logger.i('Successfully fetched ${json.length} todos');
        return json.map((e) => JsonPlaceholderTodo.fromJson(e)).toList();
      }
      _logger.e('Failed to load todos. Status code: ${response.statusCode}');
      throw Exception('Failed to load todos');
    } catch (e,s) {
      _logger.e('Error fetching todos', e, s);
      rethrow;
    }
  }

  Future<List<JsonPlaceholderPosts>> fetchPosts() async {
    _logger.i('Fetching posts from $_urlBase$_posts');
    try {
      final response = await http.get(Uri.parse(_urlBase + _posts));

      if (response.statusCode == 200) {
        final List<dynamic> json = jsonDecode(response.body);
        _logger.i('Successfully fetched ${json.length} posts');
        return json.map((e) => JsonPlaceholderPosts.fromMap(e)).toList();
      }
      _logger.e('Failed to load posts. Status code: ${response.statusCode}');
      throw Exception('Failed to load posts');
    } catch (e,s) {
      _logger.e('Error fetching posts' ,e,s);
      rethrow;
    }
  }

  Future<List<JsonPlaceholderUser>> fetchUsers() async {
    _logger.i('Fetching users from $_urlBase$_users');
    try {
      final response = await http.get(Uri.parse(_urlBase + _users));
      if (response.statusCode == 200) {
        final List<dynamic> json = jsonDecode(response.body);
        _logger.i('Successfully fetched ${json.length} users');
        return json.map((e) => JsonPlaceholderUser.fromMap(e)).toList();
      }
      _logger.e('Failed to load users. Status code: ${response.statusCode}');
      throw Exception('Failed to load users');
    } catch (e,s) {
      _logger.e('Error fetching users',e,s);
      rethrow;
    }
  }

  Future<List<JsonPlaceholderComments>> fetchComments() async {
    _logger.i('Fetching comments from $_urlBase$_comments');
    try {
      final response = await http.get(Uri.parse(_urlBase + _comments));
      if (response.statusCode == 200) {
        final List<dynamic> json = jsonDecode(response.body);
        _logger.i('Successfully fetched ${json.length} comments');
        return json.map((e) => JsonPlaceholderComments.fromJson(e)).toList();
      }
      _logger.e('Failed to load comments. Status code: ${response.statusCode}');
      throw Exception('Failed to load comments');
    } catch (e,s) {
      _logger.e('Error fetching comments',e,s);
      rethrow;
    }
  }

  Future<List<JsonPlaceholderPosts>> searchPosts(String query) async {
  final response = await http.get(Uri.parse('$_urlBase$_posts'));

  if (response.statusCode != 200) {
    throw Exception('Erro');
  }

  final List<dynamic> json = jsonDecode(response.body);

  final posts =
      json.map((e) => JsonPlaceholderPosts.fromMap(e)).toList();

  final filtered = posts.where((post) {
    return post.title.toLowerCase().contains(query.toLowerCase());
  }).toList();

  _logger.i('Encontrados ${filtered.length} posts');

  return filtered;
}
}
