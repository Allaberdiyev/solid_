import 'package:solid_/models/task_model.dart';

abstract class ReadOnlyTaskRepository {
  Future<List<Task>> getTasks();
}
