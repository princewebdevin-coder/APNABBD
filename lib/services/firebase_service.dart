import '../core/constants.dart';
import '../models/note_model.dart';

class FirebaseService {
  const FirebaseService();

  Future<List<NoteModel>> fetchNotes({String? subject}) async {
    if (subject == null || subject.isEmpty) {
      return AppMockData.notes;
    }

    return AppMockData.notes
        .where((note) => note.subject == subject)
        .toList(growable: false);
  }

  Future<List<String>> fetchNotices() async {
    return AppMockData.notices;
  }
}
