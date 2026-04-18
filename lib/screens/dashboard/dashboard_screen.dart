import 'package:flutter/material.dart';

import '../../core/constants.dart';
import '../../screens/courses/courses_screen.dart';
import '../../screens/notes/notes_screen.dart';
import '../../screens/notices/notices_screen.dart';
import '../../widgets/custom_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Academic resources in one place',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Browse courses, explore subjects, and access notes and notices quickly.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          CustomCard(
            title: 'Courses',
            subtitle: 'Select your course and semester',
            icon: Icons.school_rounded,
            onTap: () => _open(context, const CoursesScreen()),
          ),
          const SizedBox(height: 16),
          CustomCard(
            title: 'Notes',
            subtitle: 'Open class notes and revision material',
            icon: Icons.menu_book_rounded,
            onTap: () => _open(context, const NotesScreen()),
          ),
          const SizedBox(height: 16),
          CustomCard(
            title: 'Notices',
            subtitle: 'Stay updated with the latest announcements',
            icon: Icons.notifications_active_rounded,
            onTap: () => _open(context, const NoticesScreen()),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }
}
