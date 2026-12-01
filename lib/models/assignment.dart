class Assignment {
  final String id;
  final String title;
  final String course;
  final DateTime dueDate;
  final String description;
  final bool isCompleted;

  const Assignment({
    required this.id,
    required this.title,
    required this.course,
    required this.dueDate,
    required this.description,
    this.isCompleted = false,
  });

  bool get isOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return !isCompleted && dueDate.isBefore(today);
  }
}