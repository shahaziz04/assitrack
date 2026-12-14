class Assignment {
  final String id;
  final String title;
  final String course;
  final DateTime dueDate;
  final String description;
  final bool isCompleted;
  final int hours;
  final DateTime createdAt;
  final String priority;

  Assignment({
    required this.id,
    required this.title,
    required this.course,
    required this.dueDate,
    required this.description,
    this.isCompleted = false,
    this.hours = 1,
    this.priority = 'Medium',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return !isCompleted && dueDay.isBefore(today);
  }

  Assignment copyWith({
    String? id,
    String? title,
    String? course,
    DateTime? dueDate,
    String? description,
    bool? isCompleted,
    int? hours,
    String? priority,
    DateTime? createdAt,
  }) {
    return Assignment(
      id: id ?? this.id,
      title: title ?? this.title,
      course: course ?? this.course,
      dueDate: dueDate ?? this.dueDate,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      hours: hours ?? this.hours,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'course': course,
      'dueDate': dueDate.toIso8601String(),
      'description': description,
      'isCompleted': isCompleted,
      'hours': hours,
      'priority': priority,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'] as String,
      title: json['title'] as String,
      course: json['course'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      description: json['description'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      hours: json['hours'] as int? ?? 1,
      // Older saved assignments do not contain priority.
      priority: json['priority'] as String? ?? 'Medium',
      createdAt: DateTime.parse(
        json['createdAt'] as String? ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}
