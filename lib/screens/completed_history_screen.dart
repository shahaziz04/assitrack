import 'package:material_ui/material_ui.dart';

import '../models/assignment.dart';
import '../widgets/assignment_card.dart';

class CompletedHistoryScreen extends StatefulWidget {
  final List<Assignment> assignments;
  final Future<void> Function(Assignment) onAssignmentTap;

  const CompletedHistoryScreen({
    super.key,
    required this.assignments,
    required this.onAssignmentTap,
  });

  @override
  State<CompletedHistoryScreen> createState() =>
      _CompletedHistoryScreenState();
}

class _CompletedHistoryScreenState extends State<CompletedHistoryScreen> {
  static const Color purple = Color(0xFF7655B5);
  static const Color darkPurple = Color(0xFF39265F);

  @override
  Widget build(BuildContext context) {
    final completed = widget.assignments
        .where((assignment) => assignment.isCompleted)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F0FC),
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Completed History',
          style: TextStyle(
            color: darkPurple,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF397B60), Color(0xFF78B995)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF397B60).withValues(alpha: 0.17),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: Colors.white,
                      size: 38,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'YOUR ACHIEVEMENTS',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              letterSpacing: 1.4,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${completed.length} assignment${completed.length == 1 ? '' : 's'} completed',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Every completed task is progress worth celebrating.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Completed Assignments',
                style: TextStyle(
                  color: darkPurple,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              if (completed.isEmpty)
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.task_alt_rounded,
                        size: 45,
                        color: purple.withValues(alpha: 0.65),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'No completed assignments yet',
                        style: TextStyle(
                          color: darkPurple,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Completed tasks will appear here.',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...completed.map(
                  (assignment) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AssignmentCard(
                      assignment: assignment,
                      onTap: () async {
                        await widget.onAssignmentTap(assignment);
                        if (mounted) setState(() {});
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
