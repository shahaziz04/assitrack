import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'about_screen.dart';
import '../services/profile_storage.dart';
import '../models/assignment.dart';
import '../widgets/stats_card.dart';
import '../widgets/workload_card.dart';
import '../widgets/profile_avatar.dart';

class ProfileScreen extends StatefulWidget {
  final List<Assignment> assignments;

  const ProfileScreen({super.key, required this.assignments});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _nickname = 'Guest Student';
  String _matric = '';
  String _bio = 'KICT - IIUM';

  final _nicknameCtrl = TextEditingController();
  final _matricCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  bool _editing = false;
  final _storage = ProfileStorage();

  @override
  void initState() {
    super.initState();

    _nicknameCtrl.text = _nickname;
    _matricCtrl.text = _matric;
    _bioCtrl.text = _bio;

    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await _storage.loadProfile();

    if (!mounted) return;

    setState(() {
      _nickname = profile['nickname']!;
      _matric = profile['matric']!;
      _bio = profile['bio']!;

      _nicknameCtrl.text = _nickname;
      _matricCtrl.text = _matric;
      _bioCtrl.text = _bio;
    });
  }

  Future<void> _saveProfile() async {
    await _storage.saveProfile(nickname: _nickname, matric: _matric, bio: _bio);
  }

  @override
  void dispose() {
    _nicknameCtrl.dispose();
    _matricCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleEdit() async {
    final wasEditing = _editing;

    setState(() {
      if (_editing) {
        _nickname = _nicknameCtrl.text.trim().isEmpty
            ? 'Guest Student'
            : _nicknameCtrl.text.trim();

        _matric = _matricCtrl.text.trim();
        _bio = _bioCtrl.text.trim();

        _nicknameCtrl.text = _nickname;
        _matricCtrl.text = _matric;
        _bioCtrl.text = _bio;
      }

      _editing = !_editing;
    });

    if (wasEditing) {
      await _saveProfile();
    }
  }

  Future<void> _resetProfile() async {
    setState(() {
      _nickname = 'Guest Student';
      _matric = '';
      _bio = 'KICT - IIUM';

      _nicknameCtrl.text = _nickname;
      _matricCtrl.text = _matric;
      _bioCtrl.text = _bio;

      _editing = false;
    });

    await _saveProfile();
  }

  void _showAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AboutScreen(),
      ),
    );
  }

  void _showTeam() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Development Team'),
        content: const SizedBox(
          width: 300,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text('Siti Aishah binti Abdul Aziz'),
                  subtitle: Text('2316920'),
                ),
                Divider(),
                ListTile(
                  title: Text('Nur Afiqah Natasya binti Mohammad Azma'),
                  subtitle: Text('2311586'),
                ),
                Divider(),
                ListTile(
                  title: Text('Nor Nadhira binti Nor Hisham'),
                  subtitle: Text('2311522'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _shareApp() async {
    await SharePlus.instance.share(
      ShareParams(
        text:
            'AssiTrack - Organise your assignments, '
            'manage deadlines and track your academic progress. '
            'Developed by KICT students at IIUM.',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: Icon(_editing ? Icons.check : Icons.edit),
            onPressed: _toggleEdit,
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: ProfileAvatar(radius: 45),
          ),

          const SizedBox(height: 16),

          if (_editing) ...[
            TextField(
              controller: _nicknameCtrl,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _matricCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Matric Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge_outlined),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _bioCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Bio',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: _toggleEdit,
              icon: const Icon(Icons.save),
              label: const Text('Save Profile'),
            ),

            TextButton(
              onPressed: _resetProfile,
              child: const Text('Reset Profile'),
            ),
          ] else ...[
            Text(
              _nickname,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 6),

            Text(
              _matric.isEmpty ? 'Matric No. Not set' : 'Matric No. $_matric',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 6),

            Text(_bio, textAlign: TextAlign.center),

            const SizedBox(height: 12),

            Center(
              child: OutlinedButton.icon(
                onPressed: _toggleEdit,
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit Profile'),
              ),
            ),
          ],

          const SizedBox(height: 24),

          const Text(
            'Academic Progress',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          StatsCard(assignments: widget.assignments),

          const SizedBox(height: 12),

          WorkloadCard(assignments: widget.assignments),

          const SizedBox(height: 24),

          const Text(
            'Application',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About AssiTrack'),
                  subtitle: const Text('Application information'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _showAbout,
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(Icons.people_outline),
                  title: const Text('Development Team'),
                  subtitle: const Text('Meet the developers'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _showTeam,
                ),

                const Divider(height: 1),

                ListTile(
                  leading: const Icon(Icons.share_outlined),
                  title: const Text('Share AssiTrack'),
                  subtitle: const Text('Share with your friends'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _shareApp,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Center(
            child: Text(
              'AssiTrack · Version 1.0.0',
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 4),

          const Center(
            child: Text(
              'Developed for CSCI 4311 · IIUM',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
