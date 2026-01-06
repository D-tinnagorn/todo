import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/todo.dart';

part 'todo_event.freezed.dart';

@freezed
class TodoEvent with _$TodoEvent {
  const factory TodoEvent.loadTodos() = LoadTodos;
  const factory TodoEvent.addTodo(String title) = AddTodo;
  const factory TodoEvent.updateTodo(Todo todo) = UpdateTodo;
  const factory TodoEvent.deleteTodo(String id) = DeleteTodo;
}
