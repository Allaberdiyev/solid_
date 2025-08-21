class Task {
  final int id;
  final String title;
  final bool isCompleted;

  Task({required this.id, required this.title, required this.isCompleted});

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['todo'],
      isCompleted: json['completed'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "todo": title,
      "completed": isCompleted,
      "userId": 1, // dummy user
    };
  }

  Task copyWith({int? id, String? title, bool? isCompleted}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
