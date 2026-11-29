import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  final String studentName;
  final String studentId;
  final String program;
  final String year;
  final String email;

  const SummaryScreen({
    super.key,
    required this.studentName,
    required this.studentId,
    required this.program,
    required this.year,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB71C1C),
        title: const Text("Registration Summary (sscreen)", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              "Successfully Saved & Exported!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFD32F2F)),
            ),
            const SizedBox(height: 12),
            Card(child: ListTile(title: const Text("Student Name"), subtitle: Text(studentName))),
            Card(child: ListTile(title: const Text("Student ID"), subtitle: Text(studentId))),
            Card(child: ListTile(title: const Text("Program"), subtitle: Text(program))),
            Card(child: ListTile(title: const Text("Year Level"), subtitle: Text(year))),
            Card(child: ListTile(title: const Text("Email Address"), subtitle: Text(email))),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Bumalik sa pinakaunang screen (Dashboard / dscreen)
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD32F2F),
                foregroundColor: Colors.white,
              ),
              child: const Text("Back to Home Dashboard"),
            ),
          ],
        ),
      ),
    );
  }
}