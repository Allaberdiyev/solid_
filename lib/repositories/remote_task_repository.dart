import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';
import 'task_repository.dart';

class RemoteTaskRepository implements TaskRepository {
  final String baseUrl = "https://dummyjson.com/todos";

  @override
  Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List tasksJson = data['todos'];
      return tasksJson.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load tasks");
    }
  }

  @override
  Future<void> addTask(Task task) async {
    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception("Failed to add task");
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${task.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception("Failed to update task");
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    if (response.statusCode != 200) {
      throw Exception("Failed to delete task");
    }
  }
}
