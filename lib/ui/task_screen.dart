import 'package:flutter/material.dart';
import 'package:solid_/models/task_model.dart';
import '../controllers/task_controller.dart';
import '../filters/completed_task_filter.dart';
import '../filters/pending_task_filter.dart';

class TaskScreen extends StatefulWidget {
  final TaskController controller;

  const TaskScreen({super.key, required this.controller});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final TextEditingController _textController = TextEditingController();
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    tasks = await widget.controller.getTasks();
    setState(() {});
  }

  Future<void> _addTask() async {}

  Future<void> _toggleTask(Task task) async {
    await widget.controller.updateTask(
      task.copyWith(isCompleted: !task.isCompleted),
    );
    _loadTasks();
  }

  Future<void> _filterCompleted() async {
    tasks = await widget.controller.getTasks(filter: CompletedTaskFilter());
    setState(() {});
  }

  Future<void> _filterPending() async {
    tasks = await widget.controller.getTasks(filter: PendingTaskFilter());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'To-Do App (SOLID)',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done, color: Colors.white),
            onPressed: _filterCompleted,
          ),
          IconButton(
            icon: const Icon(Icons.pending, color: Colors.white),
            onPressed: _filterPending,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadTasks,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade200, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.shade100.withOpacity(0.5),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Yangi vazifa qo‘shing...',
                border: InputBorder.none,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.teal),
                  onPressed: _addTask,
                ),
              ),
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? Center(
                    child: Text(
                      "Vazifalar yo‘q ",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.teal.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: tasks.length,
                    itemBuilder: (_, i) {
                      final task = tasks[i];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 2,
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 12,
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: task.isCompleted
                                  ? Colors.grey
                                  : Colors.teal.shade900,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          trailing: Checkbox(
                            activeColor: Colors.teal,
                            value: task.isCompleted,
                            onChanged: (_) => _toggleTask(task),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
