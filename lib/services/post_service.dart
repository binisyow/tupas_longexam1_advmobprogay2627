import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/comment.dart';
import '../models/post.dart';

class PostService {
  static const _baseUrl = 'https://dummyjson.com';

  Future<List<Post>> getPostsByUser(int userId) async {
    final response = await http.get(Uri.parse('$_baseUrl/posts/user/$userId'));
    if (response.statusCode != 200) {
      throw Exception('Unable to load posts.');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['posts'] as List<dynamic>? ?? [])
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Post>> getPosts({int limit = 10, int skip = 0}) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/posts?limit=$limit&skip=$skip'),
    );
    if (response.statusCode != 200) {
      throw Exception('Unable to load newsfeed.');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['posts'] as List<dynamic>? ?? [])
        .map((item) => Post.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Comment>> getComments(int postId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/comments/post/$postId'),
    );
    if (response.statusCode != 200) {
      throw Exception('Unable to load comments.');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['comments'] as List<dynamic>? ?? [])
        .map((item) => Comment.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
