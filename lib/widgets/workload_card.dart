import 'package:material_ui/material_ui.dart';
import '../models/assignment.dart';

class WorkloadCard extends StatelessWidget {
  final List<Assignment> assignments;

  const WorkloadCard({
    super.key,
    required this.assignments,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate remaining workload
    int remainingHours = 0;

    for (final assignment in assignments) {
      if (!assignment.isCompleted) {
        remainingHours += assignment.hours;
      }
    }

    return Card(
      color: const Color(0xFFE6F0EB),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        leading: const CircleAvatar(
          radius: 24,
          backgroundColor: Color(0xFFD0E5D9),
          child: Icon(
            Icons.hourglass_bottom,
            color: Color(0xFF387557),
            size: 26,
          ),
        ),

        title: const Text(
          'Remaining Workload',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF284F3D),
          ),
        ),

        subtitle: const Text(
          'Estimated time to finish unfinished assignments',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF527060),
          ),
        ),

        trailing: Text(
          '${remainingHours}h',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF284F3D),
          ),
        ),
      ),
    );
  }
}
