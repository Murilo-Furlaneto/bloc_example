import 'dart:convert';
import 'dart:developer';

import 'package:bloc_example/model/user_model.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  static const String _baseUrl = 'https://dummyjson.com/auth';

  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  /// Login e obtenção dos tokens
  Future<UserModel> login(
    String username,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: _headers,
        body: jsonEncode({
          'username': username,
          'password': password,
          'expiresInMins': 2,
        }),
      );

      if (response.statusCode == 200) {
        return UserModel.fromMap(jsonDecode(response.body) as Map<String, dynamic>);
      }

      log(
        'Login failed: ${response.statusCode} - ${response.reasonPhrase}',
      );

      throw Exception('Failed to login');
    } catch (e, s) {
      log(
        'An error occurred during login: $e',
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// Busca o usuário autenticado
  Future<UserModel> getCurrentUser(
    String accessToken,
  ) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/me'),
        headers: {
          ..._headers,
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        return UserModel.fromMap(jsonDecode(response.body) as Map<String, dynamic>);
      }

      log(
        'Failed to fetch current user: ${response.statusCode} - ${response.reasonPhrase}',
      );

      throw Exception('Failed to fetch current user');
    } catch (e, s) {
      log(
        'An error occurred while fetching current user: $e',
        stackTrace: s,
      );
      rethrow;
    }
  }

  /// Gera um novo access token usando o refresh token
  Future<Map<String, dynamic>> refreshToken(
    String refreshToken,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/refresh'),
        headers: _headers,
        body: jsonEncode({
          'refreshToken': refreshToken,
          'expiresInMins': 60,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      log(
        'Failed to refresh token: ${response.statusCode} - ${response.reasonPhrase}',
      );

      throw Exception('Failed to refresh token');
    } catch (e, s) {
      log(
        'An error occurred while refreshing token: $e',
        stackTrace: s,
      );
      rethrow;
    }
  }
}