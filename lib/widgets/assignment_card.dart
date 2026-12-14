
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../models/assignment.dart';

class AssignmentCard extends StatefulWidget {
  final Assignment assignment;
  final VoidCallback? onTap;

  const AssignmentCard({
    super.key,
    required this.assignment,
    this.onTap,
  });

  @override
  State<AssignmentCard> createState() => _AssignmentCardState();
}

class _AssignmentCardState extends State<AssignmentCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  static const Color purple = Color(0xFF7655B5);
  static const Color darkPurple = Color(0xFF39265F);

  @override
  Widget build(BuildContext context) {
    final assignment = widget.assignment;

    final bool completed = assignment.isCompleted;
    final bool overdue = assignment.isOverdue;

    // Due Soon means the deadline is today or within the next 48 hours.
    // Completed and overdue assignments keep their existing statuses.
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(
      assignment.dueDate.year,
      assignment.dueDate.month,
      assignment.dueDate.day,
    );
    final daysUntilDue = dueDay.difference(today).inDays;
    final bool dueSoon = !completed &&
        !overdue &&
        daysUntilDue >= 0 &&
        daysUntilDue <= 2;

    final String status = completed
        ? 'Completed'
        : overdue
            ? 'Overdue'
            : dueSoon
                ? 'Due Soon'
                : 'Pending';

    final Color statusColor = completed
        ? const Color(0xFF24865A)
        : overdue
            ? const Color(0xFFD94B5B)
            : dueSoon
                ? const Color(0xFFE58A20)
                : const Color(0xFFB17A22);

    final Color statusBackground = completed
        ? const Color(0xFFE1F5E9)
        : overdue
            ? const Color(0xFFFFE8EA)
            : dueSoon
                ? const Color(0xFFFFEEDB)
                : const Color(0xFFFFF3D9);

    final Color priorityColor = assignment.priority == 'High'
        ? const Color(0xFFD94B5B)
        : assignment.priority == 'Low'
            ? const Color(0xFF24865A)
            : const Color(0xFFE09A32);

    final Color priorityBackground = assignment.priority == 'High'
        ? const Color(0xFFFFE8EA)
        : assignment.priority == 'Low'
            ? const Color(0xFFE1F5E9)
            : const Color(0xFFFFF3D9);

    final date = assignment.dueDate;

    final String formattedDate =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';

    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
      },
      onExit: (_) {
        setState(() {
          _isHovered = false;
          _isPressed = false;
        });
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 140),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(
            0,
            _isHovered ? -3 : 0,
            0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: statusColor.withValues(
                  alpha: _isHovered ? 0.15 : 0.07,
                ),
                blurRadius: _isHovered ? 24 : 14,
                offset: Offset(0, _isHovered ? 10 : 5),
              ),
              BoxShadow(
                color: purple.withValues(alpha: 0.045),
                blurRadius: 18,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 12,
                sigmaY: 12,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onTap,
                  onHighlightChanged: (value) {
                    setState(() => _isPressed = value);
                  },
                  splashColor: purple.withValues(alpha: 0.10),
                  highlightColor: purple.withValues(alpha: 0.04),
                  child: Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withValues(alpha: 0.91),
                          Colors.white.withValues(alpha: 0.66),
                          statusBackground.withValues(alpha: 0.42),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.95),
                        width: 1.3,
                      ),
                    ),
                    child: Row(
                      children: [
                        // STATUS ICON
                        Container(
                          width: 49,
                          height: 49,
                          decoration: BoxDecoration(
                            color: statusBackground,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            completed
                                ? Icons.check_circle_rounded
                                : overdue
                                    ? Icons.warning_amber_rounded
                                    : dueSoon
                                        ? Icons.schedule_rounded
                                        : Icons.assignment_rounded,
                            color: statusColor,
                            size: 25,
                          ),
                        ),

                        const SizedBox(width: 14),

                        // ASSIGNMENT INFORMATION
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                assignment.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: darkPurple,
                                  height: 1.35,
                                ),
                              ),

                              const SizedBox(height: 7),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECE5FA),
                                  borderRadius:
                                      BorderRadius.circular(8),
                                ),
                                child: Text(
                                  assignment.course,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: purple,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 9),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: priorityBackground,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.flag_rounded,
                                      size: 11,
                                      color: priorityColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${assignment.priority} Priority',
                                      style: TextStyle(
                                        color: priorityColor,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 9),

                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_month_rounded,
                                    size: 14,
                                    color: statusColor,
                                  ),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      'Due: $formattedDate',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 9),

                        // STATUS AND ARROW
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: statusBackground,
                                borderRadius:
                                    BorderRadius.circular(30),
                                border: Border.all(
                                  color: statusColor.withValues(
                                    alpha: 0.15,
                                  ),
                                ),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            if (widget.onTap != null)
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: purple.withValues(alpha: 0.65),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
