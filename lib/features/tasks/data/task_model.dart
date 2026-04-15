class TaskModel {
  final String? id;
  final String title;
  final String? description;
  final String category;
  final String time;
  final bool isCompleted;

  const TaskModel({
    this.id,
    required this.title,
    this.description,
    required this.category,
    required this.time,
    required this.isCompleted,
  });

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id']?.toString(),
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString(),
      category: map['category']?.toString() ?? 'General',
      time: map['time']?.toString() ?? '',
      isCompleted: map['is_completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'time': time,
      'is_completed': isCompleted,
    };
  }
}