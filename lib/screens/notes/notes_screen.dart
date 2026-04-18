import 'package:flutter/material.dart';

import '../../models/note_model.dart';
import '../../services/firebase_service.dart';

class NotesScreen extends StatelessWidget {
  final String? subject;
  final FirebaseService _firebaseService = const FirebaseService();

  const NotesScreen({
    super.key,
    this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject == null ? 'Notes' : '$subject Notes')),
      body: FutureBuilder<List<NoteModel>>(
        future: _firebaseService.fetchNotes(subject: subject),
        builder: (context, snapshot) {
          final notes = snapshot.data ?? const <NoteModel>[];

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (notes.isEmpty) {
            return const Center(child: Text('No notes available yet.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: notes.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(note.title),
                  subtitle: Text(note.description),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
