import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/todo.dart';

part 'todo_state.freezed.dart';

@freezed
class TodoState with _$TodoState {
  const factory TodoState({
    @Default([]) List<Todo> todos,
    @Default(false) bool loading,
  }) = _TodoState;
}
