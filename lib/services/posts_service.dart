import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_task_social_media/models/post_model.dart';
import 'package:flutter_task_social_media/models/pagination_model.dart';
import 'package:flutter_task_social_media/models/comment_model.dart';

class PostsService {
  static const String baseUrl = 'https://dummyjson.com/posts';

  // Fetch posts with pagination
  static Future<Map<String, dynamic>> fetchPostsWithPagination({int limit = 30, int skip = 0}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final postsData = data['posts'] as List;
        final posts = postsData.map((postJson) => Post.fromJson(postJson)).toList();
        final pagination = PaginationInfo.fromJson(data);

        return {
          'posts': posts,
          'pagination': pagination,
        };
      } else {
        throw Exception('Failed to load posts');
      }
    } catch (e) {
      print('Error fetching posts: $e');
      throw Exception('Failed to load posts');
    }
  }

  // Fetch posts (backward compatibility)
  static Future<List<Post>> fetchPosts({int limit = 30, int skip = 0}) async {
    final result = await fetchPostsWithPagination(limit: limit, skip: skip);
    return result['posts'] as List<Post>;
  }

  // Fetch a single post by ID
  static Future<Post?> fetchPostById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Post.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      print('Error fetching post: $e');
      return null;
    }
  }

  // Search posts by query
  static Future<List<Post>> searchPosts(String query, {int limit = 30, int skip = 0}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/search?q=$query&limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final postsData = data['posts'] as List;

        return postsData.map((postJson) => Post.fromJson(postJson)).toList();
      } else {
        throw Exception('Failed to search posts');
      }
    } catch (e) {
      print('Error searching posts: $e');
      throw Exception('Failed to search posts');
    }
  }

  // Get posts by user ID
  static Future<List<Post>> fetchPostsByUserId(int userId, {int limit = 30, int skip = 0}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/$userId?limit=$limit&skip=$skip'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final postsData = data['posts'] as List;

        return postsData.map((postJson) => Post.fromJson(postJson)).toList();
      } else {
        throw Exception('Failed to load user posts');
      }
    } catch (e) {
      print('Error fetching user posts: $e');
      throw Exception('Failed to load user posts');
    }
  }

  // Fetch comments for a specific post
  static Future<List<Comment>> fetchPostComments(int postId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$postId/comments'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final commentsData = data['comments'] as List? ?? data as List;

        return commentsData.map((commentJson) => Comment.fromJson(commentJson)).toList();
      } else {
        throw Exception('Failed to load comments');
      }
    } catch (e) {
      print('Error fetching comments: $e');
      throw Exception('Failed to load comments');
    }
  }
}