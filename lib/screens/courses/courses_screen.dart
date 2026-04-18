import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../models/course_model.dart';
import '../../widgets/custom_card.dart';
import 'semester_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: AppMockData.courses.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final course = AppMockData.courses[index];
          return CustomCard(
            title: course.name,
            subtitle: 'Browse semesters and subjects',
            icon: Icons.auto_stories_rounded,
            onTap: () => _openSemester(context, course),
          );
        },
      ),
    );
  }

  void _openSemester(BuildContext context, CourseModel course) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SemesterScreen(course: course),
      ),
    );
  }
}
