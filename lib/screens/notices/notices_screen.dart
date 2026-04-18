import 'package:flutter/material.dart';

import '../../services/firebase_service.dart';

class NoticesScreen extends StatelessWidget {
  final String? subject;
  final FirebaseService _firebaseService = const FirebaseService();

  const NoticesScreen({
    super.key,
    this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject == null ? 'Notices' : '$subject Notices'),
      ),
      body: FutureBuilder<List<String>>(
        future: _firebaseService.fetchNotices(),
        builder: (context, snapshot) {
          final notices = snapshot.data ?? const <String>[];

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (notices.isEmpty) {
            return const Center(child: Text('No notices available.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: notices.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.notifications_none_rounded),
                  title: Text(notices[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
