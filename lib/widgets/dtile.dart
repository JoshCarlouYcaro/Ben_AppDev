import 'package:flutter/material.dart';

class DashboardTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? status;

  const DashboardTile({
    super.key,
    required this.title,
    required this.icon,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: const Color(0xFFD32F2F)),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              if (status != null) ...[
                const SizedBox(height: 4),
                Text(
                  status!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}