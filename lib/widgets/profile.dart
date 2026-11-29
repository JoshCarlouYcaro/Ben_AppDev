import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFD32F2F), width: 1), // Red Border
        borderRadius: BorderRadius.circular(12),
      ),
      child: const ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFFD32F2F),
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(
          "John Ben Garcia",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        subtitle: Text(
          "BSIT - Networking Information Security(NIS)\nLPU Cavite | Android Device",
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}