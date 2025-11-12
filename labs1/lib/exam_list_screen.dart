import 'package:flutter/material.dart';
import 'exam_detail_screen.dart';
import 'exam_model.dart';
import 'package:intl/intl.dart';

class ExamListScreen extends StatelessWidget {
  final String indexNumber = '221019';

  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(subjectName: "Дискретна математика", dateTime: DateTime(2026, 1, 10, 9, 0), rooms: ["Lab1", "Lab2"]),
    Exam(subjectName: "Структурно програмирање", dateTime: DateTime(2025, 12, 12, 12, 0), rooms: ["Lab3"]),
    Exam(subjectName: "Напредно програмирање", dateTime: DateTime(2025, 1, 15, 10, 0), rooms: ["Lab1"]),
    Exam(subjectName: "Бази на податоци", dateTime: DateTime(2025, 1, 20, 11, 0), rooms: ["Lab4"]),
    Exam(subjectName: "Алгоритми", dateTime: DateTime(2025, 1, 25, 9, 0), rooms: ["Lab1"]),
    Exam(subjectName: "Веб програмирање", dateTime: DateTime(2025, 1, 27, 13, 0), rooms: ["Lab2"]),
    Exam(subjectName: "Мрежи", dateTime: DateTime(2025, 2, 2, 10, 30), rooms: ["Lab1"]),
    Exam(subjectName: "Оперативни системи", dateTime: DateTime(2025, 2, 5, 9, 0), rooms: ["Lab3"]),
    Exam(subjectName: "Мобилни апликации", dateTime: DateTime(2025, 2, 7, 12, 0), rooms: ["Lab2"]),
    Exam(subjectName: "Линеарна математика", dateTime: DateTime(2025, 2, 10, 9, 0), rooms: ["Lab2"]),
  ];

  @override
  Widget build(BuildContext context) {

    exams.sort((a, b) => b.dateTime.compareTo(a.dateTime));

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          "Распоред за испити - $indexNumber",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        leading: const Icon(Icons.event_note, color: Colors.white),
      ),

      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          final now = DateTime.now();
          final isPast = exam.dateTime.isBefore(now);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: isPast ? Colors.red[100] : Colors.blue[50],
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exam.subjectName,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isPast ? Colors.red[700] : Colors.blueAccent[800])),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 18, color: Colors.black54),
                        const SizedBox(width: 6),
                        Text(DateFormat('dd.MM.yyyy HH:mm').format(exam.dateTime)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 18, color: Colors.black54),
                        const SizedBox(width: 6),
                        Text(exam.rooms.join(", ")),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blueAccent,
              Colors.purpleAccent,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.book, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              "Вкупно испити: ${exams.length}",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}