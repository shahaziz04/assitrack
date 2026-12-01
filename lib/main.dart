import 'package:flutter/material.dart';
import 'screens/assignment_list_screen.dart';

void main() {
  runApp(const AssiTrackApp());
}

class AssiTrackApp extends StatelessWidget {
  const AssiTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AssiTrack',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
        ),
      ),

      home: const AssignmentListScreen(),
    );
  }
}