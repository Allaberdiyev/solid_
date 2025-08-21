import 'package:solid_/models/task_model.dart';

import 'task_filter.dart';

class CompletedTaskFilter implements TaskFilter {
  @override
  List<Task> apply(List<Task> tasks) {
    return tasks.where((task) => task.isCompleted).toList();
  }
}
