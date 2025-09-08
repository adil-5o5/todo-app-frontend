import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  final String baseUrl = "http://127.0.0.1:3000"; // Change for Android/iOS
  final String userId =
      "68b3047237a3af5410c22e62"; // replace with logged-in userId

  List todos = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/todos?userId=$userId"));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          todos = data["data"] ?? [];
        });
      } else {
        debugPrint("Fetch failed: ${res.body}");
      }
    } catch (e) {
      debugPrint("Error fetching todos: $e");
    }
  }

  Future<void> addTodo() async {
    final title = _titleController.text.trim();
    final desc = _descController.text.trim();
    if (title.isEmpty || desc.isEmpty) return;

    setState(() => _isLoading = true);
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/todo"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"userId": userId, "title": title, "desc": desc}),
      );

      if (res.statusCode == 200) {
        _titleController.clear();
        _descController.clear();
        fetchTodos(); // refresh after add
      } else {
        debugPrint("Add failed: ${res.body}");
      }
    } catch (e) {
      debugPrint("Error adding todo: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      final res = await http.delete(Uri.parse("$baseUrl/deletetodo?id=$id"));
      if (res.statusCode == 200) {
        fetchTodos(); // refresh after delete
      } else {
        debugPrint("Delete failed: ${res.body}");
      }
    } catch (e) {
      debugPrint("Error deleting todo: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: "Task Title"),
            ),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(hintText: "Task Description"),
            ),
            ElevatedButton(
              onPressed: _isLoading ? null : addTodo,
              child: const Text("Add Task"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: todos.isEmpty
                  ? const Center(child: Text("No tasks yet"))
                  : ListView.builder(
                      itemCount: todos.length,
                      itemBuilder: (context, index) {
                        final todo = todos[index];
                        return ListTile(
                          title: Text(todo["title"] ?? ""),
                          subtitle: Text(todo["desc"] ?? ""),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteTodo(todo["_id"]),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
  