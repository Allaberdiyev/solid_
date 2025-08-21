import 'package:solid_/models/task_model.dart';

import '../repositories/task_repository.dart';
import '../filters/task_filter.dart';

class TaskController {
  final TaskRepository repository;

  TaskController(this.repository);

  Future<void> addTask(Task task) => repository.addTask(task);

  Future<void> deleteTask(String id) => repository.deleteTask(id);

  Future<void> updateTask(Task task) => repository.updateTask(task);

  Future<List<Task>> getTasks({TaskFilter? filter}) async {
    final tasks = await repository.getTasks();
    if (filter != null) {
      return filter.apply(tasks);
    }
    return tasks;
  }
}
