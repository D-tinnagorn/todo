import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/core/socket/todo_socket.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../../domain/repository/todo_repository.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repo;
  final TodoSocket socket;

  TodoBloc(this.repo, this.socket) : super(const TodoState()) {
    // โหลดข้อมูลตอนเริ่ม
    on<LoadTodos>((_, emit) async {
      emit(state.copyWith(loading: true));
      final res = await repo.getTodos();
      emit(state.copyWith(todos: res.getOrElse(() => []), loading: false));
    });

    // Add / Update / Delete
    on<AddTodo>((e, _) async {
      await repo.addTodo(e.title);
      add(const LoadTodos());
    });
    on<UpdateTodo>((e, _) async {
      await repo.updateTodo(e.todo.id, e.todo.title, e.todo.completed);
      add(const LoadTodos());
    });
    on<DeleteTodo>((e, _) async {
      await repo.deleteTodo(e.id);
      add(const LoadTodos());
    });

    // **Listen socket updates**
    socket.onUpdate((data) {
      // เมื่อ backend emit "todo_updated"
      add(const LoadTodos()); // reload todos
    });
  }
}
