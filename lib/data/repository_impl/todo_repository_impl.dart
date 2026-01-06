import 'package:dartz/dartz.dart';
import '../../domain/entity/todo.dart';
import '../../domain/repository/todo_repository.dart';
import '../datasource/todo_api.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoApi api;

  TodoRepositoryImpl(this.api);

  @override
  Future<Either<String, List<Todo>>> getTodos() async {
    try {
      final res = await api.getTodos();
      return Right(res.map((e) => Todo.fromJson(e as Map<String, dynamic>)).toList());

    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> addTodo(String title) async {
    try {
      await api.addTodo(title);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> updateTodo(String id, String title, bool completed) async {
    try {
      await api.updateTodo(id, title, completed);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteTodo(String id) async {
    try {
      await api.deleteTodo(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
