import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';

class TodoApi {
  final Dio _dio = DioClient.dio;

  Future<List<dynamic>> getTodos() async {
    final res = await _dio.get('/todos');
    return res.data;
  }

  Future<void> addTodo(String title) async {
    await _dio.post('/todos', data: {
      'title': title,
    });
  }

Future<void> updateTodo(String id, String title, bool completed) async {
  await _dio.put('/todos/$id', data: {
    'title': title,
    'completed': completed,
  });
}

  Future<void> deleteTodo(String id) async {
    await _dio.delete('/todos/$id');
  }
}
