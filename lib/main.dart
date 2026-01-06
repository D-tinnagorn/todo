import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:todo/presentation/bloc/todo_event.dart';
import 'core/socket/socket_service.dart';
import 'data/datasource/todo_api.dart';
import 'data/repository_impl/todo_repository_impl.dart';
import 'presentation/bloc/todo_bloc.dart';
import 'presentation/pages/todo_page.dart';

void main() {
  final socket = Get.put(SocketService());

  final repo = TodoRepositoryImpl(TodoApi());

  runApp(MyApp(repo, socket));
}

class MyApp extends StatelessWidget {
  final TodoRepositoryImpl repo;
  final SocketService socket;

  const MyApp(this.repo, this.socket, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final bloc = TodoBloc(repo);
        socket.connect(() => bloc.add(LoadTodos()));
        return bloc;
      },
      child: GetMaterialApp(
        home: TodoPage(),
      ),
    );
  }
}
