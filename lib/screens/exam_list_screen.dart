import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2027, 1, 20, 9, 0),
        rooms: ['Лаб 2', 'Лаб 3'],
      ),
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 14, 12, 0),
        rooms: ['Лаб 138', 'Лаб 200АБ'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2026, 11, 18, 10, 0),
        rooms: ['Амфитеатар ФИНКИ'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2027, 1, 23, 8, 0),
        rooms: ['Б 3.1', 'Б 3.2'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи и безбедност',
        dateTime: DateTime(2026, 11, 25, 14, 0),
        rooms: ['Лаб 215', 'Лаб 315'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 1, 28, 11, 30),
        rooms: ['Амфитеатар ФИНКИ', 'Б 2.2'],
      ),
      Exam(
        subjectName: 'Софтверско инженерство',
        dateTime: DateTime(2026, 12, 4, 9, 0),
        rooms: ['Б 1'],
      ),
      Exam(
        subjectName: 'Дизајн на образовен софтвер',
        dateTime: DateTime(2026, 12, 19, 13, 0),
        rooms: ['Лаб 117'],
      ),
      Exam(
        subjectName: 'Напредни бази на податоци',
        dateTime: DateTime(2027, 2, 2, 10, 0),
        rooms: ['Лаб 2', 'Лаб 12'],
      ),
      Exam(
        subjectName: 'Компјутерска етика',
        dateTime: DateTime(2026, 11, 10, 16, 0),
        rooms: ['Амфитеатар ФИНКИ'],
      ),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 231147'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Chip(
                avatar: const Icon(Icons.school),
                label: Text('Вкупно испити: ${exams.length}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
