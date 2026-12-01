import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  child: Icon(
                    Icons.person,
                    size: 50,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Student Name',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Matric No. XXXXXXX'),
                Text('KICT - IIUM'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Preferences',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Card(
            child: SwitchListTile(
              secondary: Icon(Icons.dark_mode_outlined),
              title: Text('Dark Mode'),
              subtitle: Text('Coming in a later milestone'),
              value: false,
              onChanged: null,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'About Application',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('AssiTrack'),
              subtitle: Text(
                'Student Assignment Tracker\nVersion 1.0.0',
              ),
              isThreeLine: true,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Development Team',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Siti Aishah binti Abdul Aziz'),
                  subtitle: Text('Matric No. 2316920'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Nur Afiqah Natasya binti Mohammad Azma'),
                  subtitle: Text('Matric No. 2311586'),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Nor Nadhira binti Nor Hisham'),
                  subtitle: Text('Matric No. 2311522'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Center(
            child: Text(
              'CSCI 4311\nMobile Application Development',
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}