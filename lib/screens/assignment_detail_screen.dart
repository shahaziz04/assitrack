import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../widgets/assignment_card.dart';
import 'assignment_form_screen.dart';

class AssignmentDetailScreen extends StatelessWidget {
  final Assignment assignment;

  const AssignmentDetailScreen({
    super.key,
    required this.assignment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignment Details'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AssignmentCard(
            assignment: assignment,
          ),

          const SizedBox(height: 16),

          const Text(
            'Description',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            assignment.description,
            style: const TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 24),

          FilledButton.icon(
            icon: const Icon(Icons.edit),
            label: const Text('Edit Assignment'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AssignmentFormScreen(
                        assignment: assignment,
                      ),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete Assignment'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Delete will be implemented in Milestone 2.',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}