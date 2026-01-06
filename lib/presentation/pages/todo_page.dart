import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';
import '../../domain/entity/todo.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController c = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TodoBloc>().add(const TodoEvent.loadTodos());
  }

  void _showEditDialog(Todo todo) {
    final editController = TextEditingController(text: todo.title);
    bool completed = todo.completed;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Todo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: editController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Title',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Completed'),
                const SizedBox(width: 12),
                StatefulBuilder(
                  builder: (context, setLocal) {
                    return Switch(
                      value: completed,
                      onChanged: (v) => setLocal(() => completed = v),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updated = todo.copyWith(
                title: editController.text.trim(),
                completed: completed,
              );
              context.read<TodoBloc>().add(TodoEvent.updateTodo(updated));
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: c,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter todo title',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (c.text.trim().isEmpty) return;
                    context.read<TodoBloc>().add(TodoEvent.addTodo(c.text.trim()));
                    c.clear();
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder: (_, state) {
                if (state.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView.builder(
                  itemCount: state.todos.length,
                  itemBuilder: (_, i) {
                    final t = state.todos[i];

                    return ListTile(
                      leading: Checkbox(
                        value: t.completed,
                        onChanged: (v) {
                          final updated = t.copyWith(completed: v ?? false);
                          context.read<TodoBloc>().add(TodoEvent.updateTodo(updated));
                        },
                      ),
                      title: Text(
                        t.title,
                        style: TextStyle(
                          decoration: t.completed ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text(
                        "Created: ${t.createdAt.toLocal()}",
                        style: const TextStyle(fontSize: 12),
                      ),
                      onTap: () => _showEditDialog(t),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => context.read<TodoBloc>().add(TodoEvent.deleteTodo(t.id)),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
