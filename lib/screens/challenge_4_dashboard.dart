import 'package:flutter/material.dart';

// LEVEL 4 — UNIVERSITY DASHBOARD
// Intentionally poor colors, mismatched icon, missing cards, and bad spacing.
class Challenge4DashboardApp extends StatelessWidget {
  const Challenge4DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue.shade50,
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          title: const Text('University Dashboard'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Welcome, Student!',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo)),
                const SizedBox(height: 8),
                const Text('Choose a service',
                    style: TextStyle(fontSize: 14, color: Colors.black54)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    for (final s in const [
                      [Icons.book, 'Courses'],
                      [Icons.calendar_month, 'Schedule'],
                      [Icons.assignment, 'Tasks'],
                      [Icons.notifications, 'Notices'],
                    ]) ...[
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(children: [
                            Icon(s[0] as IconData,
                                size: 30, color: Colors.indigo),
                            const SizedBox(height: 4),
                            Text(s[1] as String,
                                style: const TextStyle(fontSize: 12)),
                          ]),
                        ),
                      ),
                      if (s[1] != 'Notices') const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('Today: 2 upcoming classes',
                      style: TextStyle(fontSize: 16, color: Colors.indigo)),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Explore'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Profile'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
