import 'read_only_task_repository.dart';
import 'write_only_task_repository.dart';

abstract class TaskRepository
    implements ReadOnlyTaskRepository, WriteOnlyTaskRepository {}
