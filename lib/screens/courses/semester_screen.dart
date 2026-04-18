import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../models/course_model.dart';
import '../subjects/subjects_screen.dart';

class SemesterScreen extends StatelessWidget {
  final CourseModel course;

  const SemesterScreen({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course.name)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppMockData.semesters.length,
        itemBuilder: (context, index) {
          final semester = AppMockData.semesters[index];
          return Card(
            child: ListTile(
              title: Text(semester),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SubjectsScreen(
                      course: course,
                      semester: semester,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
