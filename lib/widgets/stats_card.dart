
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../models/assignment.dart';

class StatsCard extends StatelessWidget {
  final List<Assignment> assignments;

  const StatsCard({
    super.key,
    required this.assignments,
  });

  static const Color purple = Color(0xFF7655B5);
  static const Color darkPurple = Color(0xFF39265F);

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

    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 16,
          sigmaY: 16,
        ),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.84),
                const Color(0xFFECE4FA).withValues(alpha: 0.70),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.95),
              width: 1.3,
            ),
            boxShadow: [
              BoxShadow(
                color: purple.withValues(alpha: 0.08),
                blurRadius: 22,
                offset: const Offset(0, 9),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  Container(
                    width: 37,
                    height: 37,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9E0F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.insights_rounded,
                      color: purple,
                      size: 21,
                    ),
                  ),

                  const SizedBox(width: 11),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Progress',
                          style: TextStyle(
                            color: darkPurple,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'A quick look at your assignments',
                          style: TextStyle(
                            color: Color(0xFF81758F),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5EC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$percentage% done',
                      style: const TextStyle(
                        color: Color(0xFF24865A),
                        fontWeight: FontWeight.w800,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 19),

              // FOUR INDIVIDUAL STATISTICS
              LayoutBuilder(
                builder: (context, constraints) {
                  final spacing = 9.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * 3) / 4;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: 9,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _StatTile(
                          label: 'Total',
                          value: total,
                          icon: Icons.layers_rounded,
                          color: const Color(0xFF5275C7),
                          background: const Color(0xFFE8EEFF),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatTile(
                          label: 'Completed',
                          value: completed,
                          icon: Icons.check_circle_rounded,
                          color: const Color(0xFF24865A),
                          background: const Color(0xFFE1F5E9),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatTile(
                          label: 'Pending',
                          value: pending,
                          icon: Icons.hourglass_top_rounded,
                          color: const Color(0xFFB17A22),
                          background: const Color(0xFFFFF3D9),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _StatTile(
                          label: 'Overdue',
                          value: overdue,
                          icon: Icons.warning_amber_rounded,
                          color: const Color(0xFFD94B5B),
                          background: const Color(0xFFFFE8EA),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 21),

              // PROGRESS SECTION
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Completion Progress',
                    style: TextStyle(
                      color: darkPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  Text(
                    '$completed / $total assignments',
                    style: const TextStyle(
                      color: Color(0xFF76658E),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: 0,
                    end: progress,
                  ),
                  duration: const Duration(milliseconds: 850),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      value: value,
                      minHeight: 10,
                      backgroundColor:
                          const Color(0xFFDCD2EE),
                      color: const Color(0xFF8A68C7),
                    );
                  },
                ),
              ),

              const SizedBox(height: 9),

              Text(
                total == 0
                    ? 'Add your first assignment to start tracking progress.'
                    : completed == total
                        ? 'Amazing! You have completed all your assignments.'
                        : '$completed out of $total assignments completed. Keep going!',
                style: const TextStyle(
                  color: Color(0xFF81758F),
                  fontSize: 10,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;
  final Color background;

  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 94),
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: background,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.055),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 19,
          ),

          const SizedBox(height: 5),

          TweenAnimationBuilder<int>(
            tween: IntTween(
              begin: 0,
              end: value,
            ),
            duration: const Duration(milliseconds: 650),
            curve: Curves.easeOutCubic,
            builder: (context, number, child) {
              return Text(
                '$number',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              );
            },
          ),

          const SizedBox(height: 3),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF71677E),
                fontSize: 9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
