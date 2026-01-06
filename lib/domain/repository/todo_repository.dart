import 'package:dartz/dartz.dart';
import '../entity/todo.dart';

abstract class TodoRepository {
  Future<Either<String, List<Todo>>> getTodos();
  
  Future<Either<String, void>> addTodo(String title);
  Future<Either<String, void>> updateTodo(String id, String title, bool completed);
  Future<Either<String, void>> deleteTodo(String id);
}
