
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../models/assignment.dart';
import '../data/assignments.dart';
import '../widgets/assignment_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/profile_avatar.dart';
import 'assignment_detail_screen.dart';
import 'assignment_form_screen.dart';
import 'profile_screen.dart';
import 'assignment_calendar_screen.dart';
import 'completed_history_screen.dart';
import '../services/assignment_storage.dart';

class AssignmentListScreen extends StatefulWidget {
  const AssignmentListScreen({super.key});

  @override
  State<AssignmentListScreen> createState() =>
      _AssignmentListScreenState();
}

class _AssignmentListScreenState
    extends State<AssignmentListScreen> {

  final AssignmentStorage _storage = AssignmentStorage();
  final List<Assignment> _assignments = [];

  final TextEditingController _searchController =
      TextEditingController();

  bool _isLoading = true;

  String _selectedFilter = 'All';
  String _selectedSort = 'Due date';

  final List<String> _filters = [
    'All',
    'This week',
    'Done',
    'Overdue',
  ];

  static const Color primaryPurple = Color(0xFF6750A4);
  static const Color darkPurple = Color(0xFF4D0135);
  static const Color lightPurple = Color(0xFFE5DBF8);

  @override
  void initState() {
    super.initState();
    _loadAssignments();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // LOAD ASSIGNMENTS
  Future<void> _loadAssignments() async {
    final savedAssignments =
        await _storage.loadAssignments();

    if (!mounted) return;

    setState(() {
      _assignments.addAll(
        savedAssignments ?? sampleAssignments,
      );
      _isLoading = false;
    });

    if (savedAssignments == null) {
      await _storage.saveAssignments(_assignments);
    }
  }

  // SEARCH, FILTER AND SORT
  List<Assignment> get _filteredAssignments {
    final now = DateTime.now();

    final today = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final weekEnd = today.add(
      const Duration(days: 7),
    );

    List<Assignment> result = List.from(_assignments);

    // FILTER
    switch (_selectedFilter) {
      case 'This week':
        result = result.where((assignment) {
          final dueDate = DateTime(
            assignment.dueDate.year,
            assignment.dueDate.month,
            assignment.dueDate.day,
          );

          return !assignment.isCompleted &&
              !dueDate.isAfter(weekEnd);
        }).toList();
        break;

      case 'Done':
        result = result.where(
          (assignment) => assignment.isCompleted,
        ).toList();
        break;

      case 'Overdue':
        result = result.where(
          (assignment) => assignment.isOverdue,
        ).toList();
        break;

      case 'All':
      default:
        break;
    }

    // SEARCH
    final query = _searchController.text
        .trim()
        .toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((assignment) {
        return assignment.title
                .toLowerCase()
                .contains(query) ||
            assignment.course
                .toLowerCase()
                .contains(query) ||
            assignment.description
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    // E2 SORT MENU
    switch (_selectedSort) {
      case 'Name':
        result.sort(
          (a, b) => a.title
              .toLowerCase()
              .compareTo(b.title.toLowerCase()),
        );
        break;

      case 'Newest':
        result.sort(
          (a, b) => b.createdAt.compareTo(a.createdAt),
        );
        break;

      case 'Due date':
      default:
        result.sort(
          (a, b) => a.dueDate.compareTo(b.dueDate),
        );
        break;
    }

    return result;
  }

  // ADD ASSIGNMENT
  Future<void> _addAssignment() async {
    final newAssignment = await Navigator.push<Assignment>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AssignmentFormScreen(),
      ),
    );

    if (!mounted) return;

    if (newAssignment != null) {
      setState(() {
        _assignments.add(newAssignment);
      });

      await _storage.saveAssignments(_assignments);
    }
  }

  // OPEN ASSIGNMENT DETAILS
  Future<void> _openAssignment(Assignment assignment) async {
    final result = await Navigator.push<AssignmentDetailResult>(
      context,
      MaterialPageRoute(
        builder: (context) => AssignmentDetailScreen(
          assignment: assignment,
        ),
      ),
    );

    if (!mounted || result == null) return;

    if (result.isDeleted) {
      setState(() {
        _assignments.removeWhere(
          (item) => item.id == assignment.id,
        );
      });

      await _storage.saveAssignments(_assignments);
      if (!mounted) return;

      // Keep the deleted item available for a short time so the user
      // can recover it if the deletion was accidental.
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: const Text('Assignment deleted.'),
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'UNDO',
              textColor: const Color(0xFFD7C5F2),
              onPressed: () async {
                if (!mounted) return;

                setState(() {
                  final alreadyExists = _assignments.any(
                    (item) => item.id == assignment.id,
                  );
                  if (!alreadyExists) {
                    _assignments.add(assignment);
                  }
                });

                await _storage.saveAssignments(_assignments);
              },
            ),
          ),
        );
      return;
    }

    final updatedAssignment = result.assignment;
    if (updatedAssignment == null) return;

    final wasCompleted = assignment.isCompleted;

    setState(() {
      final index = _assignments.indexWhere(
        (item) => item.id == updatedAssignment.id,
      );

      if (index != -1) {
        _assignments[index] = updatedAssignment;
      }
    });

    await _storage.saveAssignments(_assignments);

    // Celebrate only when the user changes an assignment from pending
    // to completed, not when they simply reopen an already completed task.
    if (mounted && !wasCompleted && updatedAssignment.isCompleted) {
      _showCompletionCelebration();
    }
  }

  // COMPLETION CELEBRATION
  void _showCompletionCelebration() {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.75, end: 1),
            duration: const Duration(milliseconds: 420),
            curve: Curves.elasticOut,
            builder: (context, scale, child) {
              return Transform.scale(
                scale: scale,
                child: child,
              );
            },
            child: Container(
              padding: const EdgeInsets.fromLTRB(25, 28, 25, 24),
              decoration: BoxDecoration(
                color: const Color(0xFFFCFAFF),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: primaryPurple.withValues(alpha: 0.18),
                    blurRadius: 28,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.auto_awesome_rounded,
                          color: Color(0xFFE5A33B), size: 23),
                      SizedBox(width: 12),
                      Icon(Icons.celebration_rounded,
                          color: primaryPurple, size: 48),
                      SizedBox(width: 12),
                      Icon(Icons.auto_awesome_rounded,
                          color: Color(0xFFE5A33B), size: 23),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Assignment completed!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: darkPurple,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Great work! One step closer to your goals.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      style: FilledButton.styleFrom(
                        backgroundColor: primaryPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('Continue'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // OPEN CALENDAR VIEW
  Future<void> _openCalendar() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => AssignmentCalendarScreen(
          assignments: _assignments,
          onAssignmentTap: _openAssignment,
        ),
      ),
    );

    if (mounted) setState(() {});
  }

  // OPEN COMPLETED ASSIGNMENT HISTORY
  Future<void> _openCompletedHistory() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => CompletedHistoryScreen(
          assignments: _assignments,
          onAssignmentTap: _openAssignment,
        ),
      ),
    );

    if (mounted) setState(() {});
  }

  // GLASS CONTAINER
  Widget _glassPanel({
    required Widget child,
    EdgeInsetsGeometry padding =
        const EdgeInsets.all(16),
    double radius = 22,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 14,
          sigmaY: 14,
        ),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.62),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryPurple.withValues(alpha: 0.09),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }

  // E2 SORT MENU
  Widget _buildSortMenu() {
    return PopupMenuButton<String>(
      tooltip: 'Sort assignments',
      onSelected: (value) {
        setState(() {
          _selectedSort = value;
        });
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      elevation: 8,
      color: const Color(0xFFFCFAFF),
      icon: const Icon(
        Icons.sort_rounded,
        color: darkPurple,
        size: 25,
      ),
      itemBuilder: (context) => [
        _sortMenuItem('Due date', Icons.calendar_month),
        _sortMenuItem('Name', Icons.sort_by_alpha),
        _sortMenuItem('Newest', Icons.access_time_rounded),
      ],
    );
  }

  PopupMenuItem<String> _sortMenuItem(
      String value, IconData icon) {
    final selected = _selectedSort == value;

    final label = value == 'Name'
        ? 'Name (A–Z)'
        : value == 'Newest'
            ? 'Newest first'
            : 'Due date';

    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: selected ? primaryPurple : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: darkPurple,
              ),
            ),
          ),
          if (selected)
            const Icon(
              Icons.check_circle_rounded,
              color: primaryPurple,
              size: 19,
            ),
        ],
      ),
    );
  }

  // WELCOME BANNER
  Widget _buildWelcomeBanner() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6750A4),
            Color(0xFF987BD0),
            Color(0xFFD7C5F2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withValues(alpha: 0.23),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -12,
            top: -18,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 115,
              color: Colors.white.withValues(alpha: 0.13),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.waving_hand_rounded,
                          color: Color(0xFFFFE6A7),
                          size: 17,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'YOUR STUDY COMPANION',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.4,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'My Assignments',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Stay organised and keep track '
                      'of your academic tasks.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                ),
                child: const Icon(
                  Icons.assignment_turned_in_rounded,
                  size: 38,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // SEARCH BAR
  Widget _buildSearchBar() {
    return _glassPanel(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 4,
      ),
      radius: 18,
      child: TextField(
        controller: _searchController,
        onChanged: (_) {
          setState(() {});
        },
        decoration: InputDecoration(
          hintText: 'Search assignments or courses...',
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 13,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: primaryPurple,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                )
              : null,
          border: InputBorder.none,
        ),
      ),
    );
  }

  // FILTER CHIPS
  Widget _buildFilters() {
    return Wrap(
      spacing: 9,
      runSpacing: 10,
      children: _filters.map((filter) {
        final selected = _selectedFilter == filter;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: primaryPurple.withValues(alpha: 0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: FilterChip(
            label: Text(filter),
            selected: selected,
            showCheckmark: false,
            selectedColor: lightPurple,
            backgroundColor: Colors.white.withValues(alpha: 0.75),
            side: BorderSide(
              color: selected
                  ? primaryPurple.withValues(alpha: 0.6)
                  : Colors.white,
            ),
            labelStyle: TextStyle(
              color: selected ? darkPurple : Colors.black87,
              fontWeight:
                  selected ? FontWeight.bold : FontWeight.normal,
              fontSize: 12,
            ),
            onSelected: (_) {
              setState(() {
                _selectedFilter = filter;
              });
            },
          ),
        );
      }).toList(),
    );
  }

  // EMPTY STATE
  Widget _buildEmptyState() {
    return _glassPanel(
      padding: const EdgeInsets.all(35),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFFEDE5FA),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 43,
              color: primaryPurple,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'No assignments found',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: darkPurple,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Try another search or filter.',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleAssignments = _filteredAssignments;

    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF3EFFA),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'AssiTrack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: darkPurple,
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Calendar',
            icon: const Icon(
              Icons.calendar_month_rounded,
              color: darkPurple,
            ),
            onPressed: _isLoading ? null : _openCalendar,
          ),
          IconButton(
            tooltip: 'Completed history',
            icon: const Icon(
              Icons.history_rounded,
              color: darkPurple,
            ),
            onPressed: _isLoading ? null : _openCompletedHistory,
          ),
          _buildSortMenu(),

          IconButton(
            icon: const ProfileAvatar(radius: 18),
            tooltip: 'Profile',
            onPressed: _isLoading
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileScreen(
                          assignments: _assignments,
                        ),
                      ),
                    );
                  },
          ),
          const SizedBox(width: 6),
        ],
      ),

      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: primaryPurple,
              ),
            )
          : Stack(
              children: [
                Positioned(
                  top: 60,
                  right: -75,
                  child: _backgroundCircle(
                    190,
                    const Color(0xFFD9C8F2),
                  ),
                ),
                Positioned(
                  top: 390,
                  left: -100,
                  child: _backgroundCircle(
                    210,
                    const Color(0xFFE6D9F7),
                  ),
                ),

                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 950,
                    ),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(
                        16, 12, 16, 100,
                      ),
                      children: [
                        _buildWelcomeBanner(),

                        const SizedBox(height: 25),

                        const Padding(
                          padding: EdgeInsets.only(left: 3),
                          child: Text(
                            'Academic Overview',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF39265F),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        _glassPanel(
                          child: StatsCard(
                            assignments: _assignments,
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Assignments',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF39265F),
                              ),
                            ),
                            Text(
                              '${visibleAssignments.length} assignments',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        _buildSearchBar(),

                        const SizedBox(height: 20),

                        const Text(
                          'Filter Assignments',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF39265F),
                          ),
                        ),

                        const SizedBox(height: 11),

                        _buildFilters(),

                        const SizedBox(height: 23),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your Task List',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF39265F),
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.sort_rounded,
                                  size: 16,
                                  color: primaryPurple,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  _selectedSort == 'Name'
                                      ? 'Name (A–Z)'
                                      : _selectedSort == 'Newest'
                                          ? 'Newest first'
                                          : 'Due date',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: primaryPurple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 13),

                        AnimatedSwitcher(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.025),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: visibleAssignments.isEmpty
                              ? _buildEmptyState()
                              : Column(
                                  key: ValueKey(
                                    '$_selectedFilter-$_selectedSort-'
                                    '${_searchController.text}-'
                                    '${visibleAssignments.length}',
                                  ),
                                  children: visibleAssignments
                                      .map(
                                        (assignment) => Padding(
                                          padding:
                                              const EdgeInsets.only(
                                            bottom: 12,
                                          ),
                                          child: AssignmentCard(
                                            assignment: assignment,
                                            onTap: () =>
                                                _openAssignment(
                                              assignment,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        elevation: 8,
        tooltip: 'Add Assignment',
        onPressed: _isLoading ? null : _addAssignment,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Assignment',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // DECORATIVE BACKGROUND CIRCLE
  Widget _backgroundCircle(double size, Color color) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.45),
          shape: BoxShape.circle,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 35,
            sigmaY: 35,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
