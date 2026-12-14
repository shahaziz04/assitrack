
import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About AssiTrack'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Application identity
          const Icon(
            Icons.assignment_outlined,
            size: 70,
            color: Colors.deepPurple,
          ),

          const SizedBox(height: 12),

          const Text(
            'AssiTrack',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            'Student Assignment Tracker',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 6),

          const Text(
            'Version 1.0.0',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 32),

          // Application description
          const Text(
            'About the Application',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'AssiTrack is a mobile application designed '
                'to help students organise their assignments, '
                'manage deadlines and monitor their academic '
                'progress in one place.\n\n'
                'The application aims to improve time management, '
                'reduce missed deadlines and encourage better '
                'academic productivity.',
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          const Text(
            'Main Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.assignment_outlined),
            title: Text('Assignment Management'),
            subtitle: Text(
              'Create, edit and delete assignments.',
            ),
          ),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.calendar_today_outlined),
            title: Text('Deadline Tracking'),
            subtitle: Text(
              'Monitor upcoming and overdue assignments.',
            ),
          ),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.search),
            title: Text('Search, Filter and Sort'),
            subtitle: Text(
              'Find and organise assignments easily.',
            ),
          ),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.bar_chart),
            title: Text('Academic Progress'),
            subtitle: Text(
              'Monitor completion and remaining workload.',
            ),
          ),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.person_outline),
            title: Text('Personalised Profile'),
            subtitle: Text(
              'Manage student profile information.',
            ),
          ),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.storage),
            title: Text('Local Data Storage'),
            subtitle: Text(
              'Retain data between application sessions.',
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          // Course information
          const Text(
            'Developed For',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'CSCI 4311',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const Text(
            'Mobile Application Development',
          ),

          const SizedBox(height: 12),

          const Text(
            'Kulliyyah of Information and '
                'Communication Technology (KICT)',
          ),

          const SizedBox(height: 8),

          const Text(
            'International Islamic University '
                'Malaysia (IIUM)',
          ),

          const SizedBox(height: 32),

          const Center(
            child: Text(
              'Developed with Flutter',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
