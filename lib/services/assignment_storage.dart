
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/assignment.dart';

class AssignmentStorage {
  static const String _key = 'assignments';


  Future<void> saveAssignments(
      List<Assignment> assignments,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = assignments
        .map((assignment) => assignment.toJson())
        .toList();

    final jsonString = jsonEncode(jsonList);

    await prefs.setString(_key, jsonString);
  }

  // Load assignments from local storage
  Future<List<Assignment>?> loadAssignments() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString(_key);

    if (jsonString == null) {
      return null;
    }

    final List<dynamic> jsonList = jsonDecode(jsonString);

    return jsonList
        .map((json) => Assignment.fromJson(
      json as Map<String, dynamic>,
    ))
        .toList();
  }
}
