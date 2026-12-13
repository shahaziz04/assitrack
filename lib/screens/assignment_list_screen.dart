import 'package:flutter/material.dart';
import '../models/assignment.dart';
import '../data/assignments.dart';
import '../widgets/assignment_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/profile_avatar.dart';
import 'assignment_detail_screen.dart';
import 'assignment_form_screen.dart';
import 'profile_screen.dart';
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

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAssignments();
  }

  Future<void> _loadAssignments() async {
    final savedAssignments = await _storage.loadAssignments();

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

  Future<void> _addAssignment() async {
    final newAssignment = await Navigator.push<Assignment>(
      context,
      MaterialPageRoute(
        builder: (context) => const AssignmentFormScreen(),
      ),
    );

    if (newAssignment != null) {
      setState(() {
        _assignments.add(newAssignment);
      });

      await _storage.saveAssignments(_assignments);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AssiTrack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF4D0135),
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const ProfileAvatar(radius: 18),
            tooltip: 'Profile',
            onPressed: _isLoading ? null : () {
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
        ],
      ),

      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFE5DBF8),
                  Color(0xFFF3EDFC),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR STUDY COMPANION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: Color(0xFF6750A4),
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'My Assignments',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4D0135),
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Stay organised and keep track '
                            'of your academic tasks.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Color(0xFF655878),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Color(0xFFF3EDFC),
                  child: Icon(
                    Icons.assignment_turned_in_outlined,
                    size: 36,
                    color: Color(0xFF7960B5),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Academic Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF39265F),
            ),
          ),

          const SizedBox(height: 8),

          StatsCard(
            assignments: _assignments,
          ),

          const SizedBox(height: 24),

          const Text(
            'Assignments',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF39265F),
            ),
          ),

          const SizedBox(height: 12),


          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _assignments.length,
            itemBuilder: (context, index) {
              final assignment = _assignments[index];

              return AssignmentCard(
                assignment: assignment,
                  onTap: () async {
                  final result =
                  await Navigator.push<AssignmentDetailResult>(
                  context,
                  MaterialPageRoute(
                  builder: (context) =>
                  AssignmentDetailScreen(
                  assignment: assignment,
                  ),
                  ),
                  );

                  if (result != null) {
                    setState(() {
                      if (result.isDeleted) {
                        _assignments.removeWhere(
                              (item) => item.id == assignment.id,
                        );
                      } else if (result.assignment != null) {
                        final index = _assignments.indexWhere(
                              (item) => item.id == result.assignment!.id,
                        );

                        if (index != -1) {
                          _assignments[index] = result.assignment!;
                        }
                      }
                    });

                    await _storage.saveAssignments(_assignments);
                  }
                },
              );
            },
          ),

          const SizedBox(height: 72),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6750A4),
        foregroundColor: Colors.white,
        tooltip: 'Add Assignment',
        onPressed: _isLoading ? null : _addAssignment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
