import 'package:solid_/models/task_model.dart';

abstract class TaskFilter {
  List<Task> apply(List<Task> tasks);
}
