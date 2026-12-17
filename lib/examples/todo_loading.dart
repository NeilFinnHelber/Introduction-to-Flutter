import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

class Todo {
  Todo({required this.title, required this.completed});

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        title: json['title'] as String,
        completed: json['completed'] as bool,
      );

  final String title;
  final bool completed;
}

// We use a free test API here, so you do not need your own server.
Future<Todo> fetchTodo() async {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/todos/1');
  final response = await http.get(url);

  if (response.statusCode != 200) {
    throw Exception('Request failed: ${response.statusCode}');
  }
  return Todo.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
}

class TodoView extends StatefulWidget {
  const TodoView({super.key});

  @override
  State<TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends State<TodoView> {
  // Stored here so that the request is not sent again on every rebuild.
  late final Future<Todo> _todo = fetchTodo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FutureBuilder<Todo>(
        future: _todo,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          final todo = snapshot.data;
          if (todo == null) {
            return const CircularProgressIndicator();
          }
          return Text(todo.title);
        },
      ),
    );
  }
}
