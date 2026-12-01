import 'package:flutter/material.dart';
import '../models/assignment.dart';

class AssignmentCard extends StatelessWidget {
  final Assignment assignment;
  final VoidCallback? onTap;

  const AssignmentCard({
    super.key,
    required this.assignment,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final String status = assignment.isCompleted
        ? 'Completed'
        : assignment.isOverdue
        ? 'Overdue'
        : 'Pending';

    final Color statusColor = assignment.isCompleted
        ? Colors.green
        : assignment.isOverdue
        ? Colors.red
        : Colors.orange;

    final date = assignment.dueDate;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: assignment.isOverdue
          ? Colors.red.shade50
          : null,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(
          Icons.assignment_outlined,
          color: statusColor,
          size: 32,
        ),
        title: Text(
          assignment.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(assignment.course),
            Text(
              'Due: ${date.day}/${date.month}/${date.year}',
            ),
            const SizedBox(height: 6),
            Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: onTap != null
            ? const Icon(Icons.chevron_right)
            : null,
        onTap: onTap,
      ),
    );
  }
}