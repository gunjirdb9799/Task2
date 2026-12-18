import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class UserData {
  const UserData({
    required this.id,
    required this.name,
    required this.message,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String message;
  final DateTime createdAt;

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiService {
  ApiService._();

  static const _configuredBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get _baseUrl {
    if (_configuredBaseUrl.isNotEmpty) {
      return _configuredBaseUrl;
    }

    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return 'http://localhost:5000';
    }

    return 'http://10.0.2.2:5000';
  }

  static Uri _userDataUri([int? id]) {
    final path = id == null ? 'api/userdata' : 'api/userdata/$id';
    return Uri.parse('$_baseUrl/$path');
  }

  static Future<UserData> createUserData({
    required String name,
    required String message,
  }) async {
    final response = await http.post(
      _userDataUri(),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'message': message}),
    );

    return _parseUserData(response);
  }

  static Future<UserData> getUserData(int id) async {
    final response = await http.get(_userDataUri(id));
    return _parseUserData(response);
  }

  static UserData _parseUserData(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        'The server returned ${response.statusCode}: ${response.body}',
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return UserData.fromJson(json);
  }
}
