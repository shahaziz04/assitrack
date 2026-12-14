
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/assignment_list_screen.dart';

void main() {
  runApp(const AssiTrackApp());
}

class AssiTrackApp extends StatelessWidget {
  const AssiTrackApp({super.key});

  static const Color primaryPurple = Color(0xFF7655B5);

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryPurple,
        brightness: Brightness.light,
      ),
    );

    return MaterialApp(
      title: 'AssiTrack',
      debugShowCheckedModeBanner: false,

      theme: baseTheme.copyWith(
        scaffoldBackgroundColor: const Color(0xFFF4F0FC),

        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xFFF4F0FC),
          foregroundColor: Color(0xFF39265F),
          surfaceTintColor: Colors.transparent,
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: primaryPurple,
              width: 1.5,
            ),
          ),
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
        ),
      ),

      // Apply Plus Jakarta Sans throughout the application.
      builder: (context, child) {
        return DefaultTextStyle.merge(
          style: GoogleFonts.plusJakartaSans(),
          child: child ?? const SizedBox.shrink(),
        );
      },

      home: const AssignmentListScreen(),
    );
  }
}
