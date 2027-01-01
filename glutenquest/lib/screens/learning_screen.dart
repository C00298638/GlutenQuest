
import 'package:flutter/material.dart';

import 'scanner_screen.dart';

class LearningScreen extends StatelessWidget {
  const LearningScreen({super.key});

  static const Color green = Color(0xFF23845B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learning',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Expand your knowledge',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Learn about gluten-free living and make more informed food choices.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),

          // Gluten basics
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: green,
                size: 32,
              ),
              title: const Text('Gluten Basics'),
              subtitle: const Text(
                'Understand gluten and where it is found.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),

          // Food labels
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.fact_check_outlined,
                color: green,
                size: 32,
              ),
              title: const Text('Reading Food Labels'),
              subtitle: const Text(
                'Learn what to look for on food packaging.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),

          // Food scanner
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.qr_code_scanner,
                color: green,
                size: 32,
              ),
              title: const Text('Food Scanner'),
              subtitle: const Text(
                'Explore the planned food scanning feature.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ScannerScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
