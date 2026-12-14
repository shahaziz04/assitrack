
import 'package:material_ui/material_ui.dart';

import '../models/assignment.dart';

class AssignmentFormScreen extends StatefulWidget {
  final Assignment? assignment;

  const AssignmentFormScreen({
    super.key,
    this.assignment,
  });

  @override
  State<AssignmentFormScreen> createState() =>
      _AssignmentFormScreenState();
}

class _AssignmentFormScreenState extends State<AssignmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _courseController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime? _dueDate;
  bool _isCompleted = false;
  String _priority = 'Medium';

  static const Color primaryPurple = Color(0xFF7655B5);
  static const Color darkPurple = Color(0xFF39265F);

  bool get isEditing => widget.assignment != null;

  @override
  void initState() {
    super.initState();

    final assignment = widget.assignment;

    if (assignment != null) {
      _titleController.text = assignment.title;
      _courseController.text = assignment.course;
      _descriptionController.text = assignment.description;
      _dueDate = assignment.dueDate;
      _isCompleted = assignment.isCompleted;

      _priority = ['High', 'Medium', 'Low'].contains(assignment.priority)
          ? assignment.priority
          : 'Medium';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _courseController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryPurple,
          ),
        ),
        child: child!,
      ),
    );

    if (selectedDate != null && mounted) {
      setState(() => _dueDate = selectedDate);
    }
  }

  void _saveAssignment() {
    if (!_formKey.currentState!.validate()) return;

    if (_dueDate == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Please select a due date.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    final existing = widget.assignment;

    final saved = existing != null
        ? existing.copyWith(
            title: _titleController.text.trim(),
            course: _courseController.text.trim(),
            description: _descriptionController.text.trim(),
            dueDate: _dueDate!,
            isCompleted: _isCompleted,
            priority: _priority,
          )
        : Assignment(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            title: _titleController.text.trim(),
            course: _courseController.text.trim(),
            description: _descriptionController.text.trim(),
            dueDate: _dueDate!,
            isCompleted: _isCompleted,
            priority: _priority,
          );

    Navigator.pop(context, saved);
  }

  String get _formattedDate {
    if (_dueDate == null) return 'Choose your deadline';

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${_dueDate!.day} ${months[_dueDate!.month - 1]} ${_dueDate!.year}';
  }

  Color get _priorityColor {
    switch (_priority) {
      case 'High':
        return const Color(0xFFD94B5B);
      case 'Low':
        return const Color(0xFF24865A);
      default:
        return const Color(0xFFE09A32);
    }
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: darkPurple,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _inputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: darkPurple,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 13,
            ),
            prefixIcon: maxLines == 1
                ? Icon(
                    icon,
                    color: primaryPurple,
                    size: 20,
                  )
                : null,
            alignLabelWithHint: maxLines > 1,
            filled: true,
            fillColor: const Color(0xFFF8F6FC),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: primaryPurple.withValues(alpha: 0.08),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(
                color: primaryPurple,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _section({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: Colors.white,
          width: 1.3,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6750A4),
            Color(0xFF987BD0),
            Color(0xFFC4A9EA),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withValues(alpha: 0.2),
            blurRadius: 22,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEditing ? 'UPDATE YOUR TASK' : 'PLAN YOUR WORK',
                  style: const TextStyle(
                    fontSize: 10,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  isEditing ? 'Edit Assignment' : 'New Assignment',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  isEditing
                      ? 'Make changes to your academic task.'
                      : 'Add a new task to stay on track.',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            isEditing
                ? Icons.edit_note_rounded
                : Icons.add_task_rounded,
            color: Colors.white,
            size: 43,
          ),
        ],
      ),
    );
  }

  Widget _buildDateCard() {
    return InkWell(
      onTap: _selectDate,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: const Color(0xFFF0EAFB),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: primaryPurple.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month_rounded,
              color: primaryPurple,
              size: 25,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _dueDate == null
                        ? 'Due date'
                        : 'Selected deadline',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _formattedDate,
                    style: const TextStyle(
                      color: darkPurple,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: primaryPurple,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F0FC),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          isEditing ? 'Edit Task' : 'Create Task',
          style: const TextStyle(
            color: darkPurple,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
              children: [
                _buildHeader(),
                const SizedBox(height: 22),

                // ASSIGNMENT DETAILS
                _section(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle(
                        'Assignment Details',
                        'Tell us about your academic task.',
                      ),
                      const SizedBox(height: 22),
                      _inputField(
                        label: 'Assignment Title',
                        hint: 'e.g. Research Paper',
                        icon: Icons.assignment_rounded,
                        controller: _titleController,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Please enter assignment title'
                                : null,
                      ),
                      const SizedBox(height: 18),
                      _inputField(
                        label: 'Course Name',
                        hint: 'e.g. Mobile Application Development',
                        icon: Icons.school_rounded,
                        controller: _courseController,
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Please enter course name'
                                : null,
                      ),
                      const SizedBox(height: 18),
                      _inputField(
                        label: 'Description',
                        hint: 'Add details about your task...',
                        icon: Icons.notes_rounded,
                        controller: _descriptionController,
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // DEADLINE
                _section(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle(
                        'Deadline',
                        'When should this assignment be completed?',
                      ),
                      const SizedBox(height: 16),
                      _buildDateCard(),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // PRIORITY
                _section(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle(
                        'Assignment Priority',
                        'Choose how urgent this task is.',
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: _priority,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFF8F6FC),
                          prefixIcon: Icon(
                            Icons.flag_rounded,
                            color: _priorityColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: primaryPurple.withValues(alpha: 0.08),
                            ),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'High',
                            child: Text('High Priority'),
                          ),
                          DropdownMenuItem(
                            value: 'Medium',
                            child: Text('Medium Priority'),
                          ),
                          DropdownMenuItem(
                            value: 'Low',
                            child: Text('Low Priority'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _priority = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // COMPLETION STATUS
                _section(
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _isCompleted,
                    activeThumbColor: Colors.white,
                    activeTrackColor: const Color(0xFF24865A),
                    title: const Text(
                      'Mark as completed',
                      style: TextStyle(
                        color: darkPurple,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    subtitle: const Text(
                      'Update the status of this assignment.',
                      style: TextStyle(fontSize: 11),
                    ),
                    secondary: Icon(
                      Icons.check_circle_rounded,
                      color: _isCompleted
                          ? const Color(0xFF24865A)
                          : Colors.grey,
                    ),
                    onChanged: (value) =>
                        setState(() => _isCompleted = value),
                  ),
                ),

                const SizedBox(height: 24),

                // SAVE BUTTON
                SizedBox(
                  height: 55,
                  child: FilledButton.icon(
                    onPressed: _saveAssignment,
                    icon: Icon(
                      isEditing
                          ? Icons.save_rounded
                          : Icons.add_task_rounded,
                    ),
                    label: Text(
                      isEditing
                          ? 'Save Changes'
                          : 'Create Assignment',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: primaryPurple,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // CANCEL BUTTON
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
