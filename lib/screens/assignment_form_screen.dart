import 'package:flutter/material.dart';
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

class _AssignmentFormScreenState
    extends State<AssignmentFormScreen> {

  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _courseController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime? _dueDate;
  bool _isCompleted = false;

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
    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null && mounted) {
      setState(() {
        _dueDate = selectedDate;
      });
    }
  }

  void _saveAssignment() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_dueDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a due date.'),
        ),
      );
      return;
    }

    final existingAssignment = widget.assignment;

    final Assignment savedAssignment;

    if (existingAssignment != null) {
      savedAssignment = existingAssignment.copyWith(
          title: _titleController.text.trim(),
          course: _courseController.text.trim(),
          description: _descriptionController.text.trim(),
          dueDate: _dueDate!,
          isCompleted: _isCompleted,
      );
    } else {
      savedAssignment = Assignment(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        course: _courseController.text.trim(),
        description: _descriptionController.text.trim(),
        dueDate: _dueDate!,
        isCompleted: _isCompleted,
      );
    }
    Navigator.pop(context, savedAssignment);
  }

  @override
  Widget build(BuildContext context) {
    final bool isEditing = widget.assignment != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? 'Edit Assignment'
              : 'Add Assignment',
        ),
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Assignment Title',
                prefixIcon: Icon(Icons.assignment),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter assignment title';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _courseController,
              decoration: const InputDecoration(
                labelText: 'Course Name',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter course name';
                }
                return null;
              },
            ),

            const SizedBox(height: 16),

            OutlinedButton.icon(
              onPressed: _selectDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                _dueDate == null
                    ? 'Select Due Date'
                    : '${_dueDate!.day}/'
                    '${_dueDate!.month}/'
                    '${_dueDate!.year}',
              ),
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            CheckboxListTile(
              title: const Text('Completed'),
              value: _isCompleted,
              onChanged: (value) {
                setState(() {
                  _isCompleted = value ?? false;
                });
              },
            ),

            const SizedBox(height: 16),

            FilledButton(
              onPressed: _saveAssignment,
              child: Text(
                isEditing ? 'Update Assignment' : 'Save Assignment',
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}