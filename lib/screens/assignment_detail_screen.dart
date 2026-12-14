import 'package:material_ui/material_ui.dart';
import '../models/assignment.dart';
import '../widgets/assignment_card.dart';
import 'assignment_form_screen.dart';

class AssignmentDetailResult {
  final Assignment? assignment;
  final bool isDeleted;

  const AssignmentDetailResult.updated(this.assignment)
    : isDeleted = false;

  const AssignmentDetailResult.deleted()
    : assignment = null,
      isDeleted = true;
}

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
            onPressed: () async {
              final updatedAssignment =
                  await Navigator.push<Assignment>(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AssignmentFormScreen(
                        assignment: assignment,
                      ),
                ),
              );

              if (updatedAssignment != null && context.mounted) {
                Navigator.pop(
                  context,
                  AssignmentDetailResult.updated(
                    updatedAssignment,
                  ),
                );
              }
            },
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete Assignment'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            onPressed: () async {
              final confirmDelete = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete Assignment?'),
                  content: const Text(
                    'Are you sure you want to delete this assignment?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );

              if (confirmDelete == true && context.mounted) {
                Navigator.pop(
                  context,
                  const AssignmentDetailResult.deleted(),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}