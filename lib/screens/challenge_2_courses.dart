import 'package:flutter/material.dart';

// LEVEL 2 — COURSE CARDS
// There is no missing source code: improve the visible layout with widgets.
class Challenge2CoursesApp extends StatelessWidget {
  const Challenge2CoursesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Courses'),
          centerTitle: true,
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Enrolled Courses',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(children: const [
                        Icon(Icons.computer, size: 28, color: Colors.indigo),
                        Text('Mobile App', style: TextStyle(fontSize: 12)),
                        Text('CS201', style: TextStyle(fontSize: 12)),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(children: const [
                        Icon(Icons.calculate, size: 28, color: Colors.indigo),
                        Text('Data Science', style: TextStyle(fontSize: 12)),
                        Text('CS202', style: TextStyle(fontSize: 12)),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(children: const [
                        Icon(Icons.cloud, size: 28, color: Colors.indigo),
                        Text('Cloud', style: TextStyle(fontSize: 12)),
                        Text('CS203', style: TextStyle(fontSize: 12)),
                      ]),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Total Courses: 3',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo)),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('View All Courses'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
