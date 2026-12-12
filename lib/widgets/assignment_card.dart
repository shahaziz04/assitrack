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
        ? const Color(0xFF2E7D32)
        : assignment.isOverdue
        ? const Color(0xFFC62828)
        : const Color(0xFF9A6700);

    final Color cardColor = assignment.isCompleted
        ? const Color(0xFFE6F2E8)
        : assignment.isOverdue
        ? const Color(0xFFFCE8E8)
        : const Color(0xFFFDF8E1);

    final date = assignment.dueDate;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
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
            ? Icon(
          Icons.chevron_right,
          color: statusColor,
        )
            : null,
        onTap: onTap,
      ),
    );
  }
}
