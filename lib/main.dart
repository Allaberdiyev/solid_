import 'package:flutter/material.dart';
import 'controllers/task_controller.dart';
import 'repositories/remote_task_repository.dart';
import 'ui/task_screen.dart';

void main() {
  final repository = RemoteTaskRepository();
  final controller = TaskController(repository);

  runApp(MyApp(controller: controller));
}

class MyApp extends StatelessWidget {
  final TaskController controller;

  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskScreen(controller: controller),
    );
  }
}
