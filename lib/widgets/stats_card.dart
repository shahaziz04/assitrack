import 'package:flutter/material.dart';
import '../models/assignment.dart';

class StatsCard extends StatelessWidget {
  final List<Assignment> assignments;

  const StatsCard({
    super.key,
    required this.assignments,
  });

  @override
  Widget build(BuildContext context) {
    final total = assignments.length;

    final completed = assignments
        .where((assignment) => assignment.isCompleted)
        .length;

    final overdue = assignments
        .where((assignment) => assignment.isOverdue)
        .length;

    final pending = total - completed - overdue;

    final progress = total == 0 ? 0.0 : completed / total;
    final percentage = (progress * 100).round();

    return Card(
      color: const Color(0xFFEDE6FA),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _statItem(
                    'Total',
                    total,
                    const Color(0xFF0D47A1),
                  ),
                ),

                Expanded(
                  child: _statItem(
                    'Completed',
                    completed,
                    const Color(0xFF2E7D32),
                  ),
                ),

                Expanded(
                  child: _statItem(
                    'Pending',
                    pending,
                    const Color(0xFF9A6700),
                  ),
                ),

                Expanded(
                  child: _statItem(
                    'Overdue',
                    overdue,
                    const Color(0xFFC62828),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(
              color: Color(0xFFCEC3E0),
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Completion Progress',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF423078),
                  ),
                ),

                Text(
                  '$percentage%',
                  style: const TextStyle(
                    color: Color(0xFF2E7D32),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFD8CBEF),
              color: const Color(0xFF4CAF50),
              borderRadius: BorderRadius.circular(8),
            ),

            const SizedBox(height: 8),

            Text(
              '$completed out of $total assignments completed',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF655878),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(
      String label,
      int value,
      Color color,
      ) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF494052),
          ),
        ),
      ],
    );
  }
}
