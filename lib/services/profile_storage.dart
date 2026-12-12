
import 'package:shared_preferences/shared_preferences.dart';

class ProfileStorage {
  Future<void> saveProfile({
    required String nickname,
    required String matric,
    required String bio,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('profile_nickname', nickname);
    await prefs.setString('profile_matric', matric);
    await prefs.setString('profile_bio', bio);
  }

  Future<Map<String, String>> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'nickname':
      prefs.getString('profile_nickname') ?? 'Guest Student',
      'matric':
      prefs.getString('profile_matric') ?? '',
      'bio':
      prefs.getString('profile_bio') ?? 'KICT - IIUM',
    };
  }
}
