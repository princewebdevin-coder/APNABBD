import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../models/course_model.dart';
import '../../models/subject_model.dart';
import '../../widgets/custom_button.dart';
import '../notes/notes_screen.dart';
import '../notices/notices_screen.dart';

class SubjectsScreen extends StatelessWidget {
  final CourseModel course;
  final String semester;

  const SubjectsScreen({
    super.key,
    required this.course,
    required this.semester,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${course.name} • $semester'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: AppMockData.subjects.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final subject = AppMockData.subjects[index];
          return _SubjectTile(
            subject: subject,
            onOpenNotes: () => _openNotes(context, subject),
            onOpenNotices: () => _openNotices(context, subject),
          );
        },
      ),
    );
  }

  void _openNotes(BuildContext context, SubjectModel subject) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NotesScreen(subject: subject.name),
      ),
    );
  }

  void _openNotices(BuildContext context, SubjectModel subject) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => NoticesScreen(subject: subject.name),
      ),
    );
  }
}

class _SubjectTile extends StatelessWidget {
  final SubjectModel subject;
  final VoidCallback onOpenNotes;
  final VoidCallback onOpenNotices;

  const _SubjectTile({
    required this.subject,
    required this.onOpenNotes,
    required this.onOpenNotices,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subject.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              subject.code,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Notes',
                    icon: Icons.notes_rounded,
                    onPressed: onOpenNotes,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Notices',
                    icon: Icons.campaign_rounded,
                    onPressed: onOpenNotices,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
