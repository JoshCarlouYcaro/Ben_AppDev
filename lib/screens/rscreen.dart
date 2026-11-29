import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'sscreen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  String selectedProgram = 'BSIT-NS';
  final List<String> programs = ['BSIT-NS', 'BSIT-WM', 'BSCS-DS', 'BSCS-SE'];

  Future<void> saveToLocalPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("student_name", nameController.text);
    await prefs.setString("student_id", idController.text);
    await prefs.setString("student_program", selectedProgram);
  }

  Future<void> generateStudentTextFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/student_info.txt');

      String fileContent = '''
STUDENT INFORMATION
------------------
Name: ${nameController.text}
ID: ${idController.text}
Program: $selectedProgram
Year: ${yearController.text}
Email: ${emailController.text}
''';

      await file.writeAsString(fileContent);
    } catch (e) {
      print("Error saving file: $e");
    }
  }

  void handleSubmit() {
    if (nameController.text.isEmpty || idController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error: Please fill in required fields!"),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    saveToLocalPreferences();
    generateStudentTextFile();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryScreen(
          studentName: nameController.text,
          studentId: idController.text,
          program: selectedProgram,
          year: yearController.text,
          email: emailController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB71C1C),
        title: const Text("Student Registration (rscreen)", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Student Name *', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: idController,
              decoration: const InputDecoration(labelText: 'Student ID *', prefixIcon: Icon(Icons.badge)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(Icons.email)),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: yearController,
              decoration: const InputDecoration(labelText: 'Year Level', prefixIcon: Icon(Icons.class_)),
            ),
            const SizedBox(height: 16),
            const Text("Program", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD32F2F))),
            DropdownButton<String>(
              value: selectedProgram,
              isExpanded: true,
              items: programs.map((String prog) {
                return DropdownMenuItem<String>(
                  value: prog,
                  child: Text(prog),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedProgram = newValue!;
                });
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: handleSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD32F2F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Submit & Save", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}