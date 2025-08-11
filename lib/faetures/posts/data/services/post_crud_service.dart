import 'package:dio/dio.dart';
import '../models/post_model.dart';

class PostCrudService {
  final Dio _dio = Dio();
  final String baseUrl = "https://crudcrud.com/api/0ac6513c580a491a9755899dfe33bf60";
  final String resource = "posts";

  // Create a new post
  Future<Post> createPost(Post post) async {
    try {
      final url = '$baseUrl/$resource';
      final response = await _dio.post(url, data: post.toJson());
      if (response.statusCode == 201) {
        return Post.fromJson(response.data);
      } else {
        throw Exception('Failed to create post');
      }
    } catch (e) {
      throw Exception('Failed to create post: $e');
    }
  }

  // Get all posts
  Future<List<Post>> getPosts() async {
    try {
      final url = '$baseUrl/$resource';
      final response = await _dio.get(url);
      if (response.statusCode == 200 && response.data != null) {
        return (response.data as List).map((json) => Post.fromJson(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }

  // Get a single post by ID
  Future<Post> getPost(String id) async {
    try {
      final url = '$baseUrl/$resource/$id';
      final response = await _dio.get(url);
      if (response.statusCode == 200) {
        return Post.fromJson(response.data);
      } else {
        throw Exception('Failed to fetch post');
      }
    } catch (e) {
      throw Exception('Failed to fetch post: $e');
    }
  }
  
  // Update a post
  Future<void> updatePost(Post post) async {
    try {
      if (post.id == null) {
        throw Exception('Post ID is required for updating');
      }
      final url = '$baseUrl/$resource/${post.id}';
      await _dio.put(url, data: post.toJson());
    } catch (e) {
      throw Exception('Failed to update post: $e');
    }
  }

  // Delete a post
  Future<void> deletePost(String id) async {
    try {
      final url = '$baseUrl/$resource/$id';
      await _dio.delete(url);
    } catch (e) {
      throw Exception('Failed to delete post: $e');
    }
  }
}