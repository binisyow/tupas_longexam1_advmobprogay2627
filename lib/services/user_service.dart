import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

class UserService {
  static const _baseUrl = 'https://dummyjson.com';
  static const _userKey = 'logged_in_user';

  Future<User?> currentUser() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_userKey);
    if (value == null) return null;
    return User.fromJson(jsonDecode(value) as Map<String, dynamic>);
  }

  Future<User> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username.trim(),
        'password': password,
        'expiresInMins': 60,
      }),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Invalid username or password.');
    }
    final user = User.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_userKey, jsonEncode(user.toJson()));
    return user;
  }

  Future<void> signOut() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_userKey);
  }
}
