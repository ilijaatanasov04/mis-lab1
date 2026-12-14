import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;
    final String dateText = '${date.day}.${date.month}.${date.year}';
    final String timeText =
        '${date.hour}:${date.minute.toString().padLeft(2, '0')}';

    final Duration difference = date.difference(DateTime.now());
    final String remaining = difference.isNegative
        ? 'Испитот е поминат'
        : '${difference.inDays} дена, ${difference.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subjectName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Датум'),
              subtitle: Text(dateText),
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Време'),
              subtitle: Text(timeText),
            ),
            ListTile(
              leading: const Icon(Icons.meeting_room),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),
            ListTile(
              leading: const Icon(Icons.timer),
              title: const Text('Преостанато време'),
              subtitle: Text(
                remaining,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
