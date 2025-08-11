import 'package:crud/faetures/posts/data/models/unicorn_model.dart';
import 'package:dio/dio.dart';

class CrudService {
  final Dio _dio = Dio();
  final String baseUrl = "https://crudcrud.com/api/0ac6513c580a491a9755899dfe33bf60";
  final String resource = "unicorns";

  // CREATE (POST)
  Future<Response> createItem(Unicorn unicorn) async {
    try {
      final url = '$baseUrl/$resource';
      final response = await _dio.post(
        url,
        data: unicorn,
        options: Options(contentType: Headers.jsonContentType),
      );
      return response;
    } on DioException catch (e) {
      // Dio's error handling is more detailed than http
      throw Exception('Failed to create item: ${e.response?.statusCode} - ${e.response?.statusMessage}');
    }
  }

  // READ (GET all)
  Future<Response> readAllItems() async {
    try {
      final url = '$baseUrl/$resource';
      final response = await _dio.get(url);
      return response;
    } on DioException catch (e) {
      throw Exception('Failed to read items: ${e.response?.statusCode} - ${e.response?.statusMessage}');
    }
  }

  // READ (GET single)
  Future<Response> readItem(String id) async {
    try {
      final url = '$baseUrl/$resource/$id';
      final response = await _dio.get(url);
      return response;
    } on DioException catch (e) {
      throw Exception('Failed to read item: ${e.response?.statusCode} - ${e.response?.statusMessage}');
    }
  }

  // UPDATE (PUT)
  Future<Response> updateItem(String id, Unicorn unicorn) async {
    try {
      final url = '$baseUrl/$resource/$id';
      final response = await _dio.put(
        url,
        data: unicorn.toJson(),
        options: Options(contentType: Headers.jsonContentType),
      );
      return response;
    } on DioException catch (e) {
      throw Exception('Failed to update item: ${e.response?.statusCode} - ${e.response?.statusMessage}');
    }
  }

  // DELETE
  Future<Response> deleteItem(String id) async {
    try {
      final url = '$baseUrl/$resource/$id';
      final response = await _dio.delete(url);
      return response;
    } on DioException catch (e) {
      throw Exception('Failed to delete item: ${e.response?.statusCode} - ${e.response?.statusMessage}');
    }
  }
}