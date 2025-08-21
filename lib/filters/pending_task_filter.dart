import 'package:solid_/models/task_model.dart';

import 'task_filter.dart';

class PendingTaskFilter implements TaskFilter {
  @override
  List<Task> apply(List<Task> tasks) {
    return tasks.where((task) => !task.isCompleted).toList();
  }
}
