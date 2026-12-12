
import '../models/assignment.dart';

final List<Assignment> sampleAssignments = [
  Assignment(
    id: '1',
    title: 'Lab Report',
    course: 'Machine Learning',
    dueDate: DateTime.now().subtract(
      const Duration(days: 2),
    ),
    description:
    'Complete the lab report and submit through iTaleem.',
    hours: 4,
  ),

  Assignment(
    id: '2',
    title: 'Mobile App Project',
    course: 'Mobile Application Development',
    dueDate: DateTime.now().add(
      const Duration(days: 3),
    ),
    description: 'Complete Milestone 1 for AssiTrack.',
    hours: 6,
  ),

  Assignment(
    id: '3',
    title: 'Linux Administration Report',
    course: 'Network and Systems Administration',
    dueDate: DateTime.now().add(
      const Duration(days: 5),
    ),
    description:
    'Prepare the report and include screenshots.',
    isCompleted: true,
    hours: 5,
  ),

  Assignment(
    id: '4',
    title: 'Security Case Study',
    course: 'IT Security',
    dueDate: DateTime.now().add(
      const Duration(days: 7),
    ),
    description: 'Analyse the security case study.',
    hours: 5,
  ),

  Assignment(
    id: '5',
    title: 'Tutorial 4',
    course: 'Computation and Complexity',
    dueDate: DateTime.now().add(
      const Duration(days: 10),
    ),
    description: 'Answer all tutorial questions.',
    hours: 3,
  ),
];
