import 'package:flutter/material.dart';
import 'screens/dscreen.dart'; // Tumatawag sa iyong dscreen.dart

void main() {
  runApp(const LpuStudentApp());
}

class LpuStudentApp extends StatelessWidget {
  const LpuStudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LPU Student Information App',
      debugShowCheckedModeBanner: false,
      // Itinatakda ang Dark Theme na may Black at Crimson Red accents
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212), // Black background
        primaryColor: const Color(0xFFD32F2F), // Red accent
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFD32F2F),
          secondary: const Color(0xFFB71C1C),
          surface: const Color(0xFF1E1E1E),
        ),
        useMaterial3: true,
      ),
      // Ang ating pangunahing dashboard screen
      home: const DashboardScreen(),
    );
  }
}