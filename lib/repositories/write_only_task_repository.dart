import 'package:solid_/models/task_model.dart';

abstract class WriteOnlyTaskRepository {
  Future<void> addTask(Task task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(String id);
}
