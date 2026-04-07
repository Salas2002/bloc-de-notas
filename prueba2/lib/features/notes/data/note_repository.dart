import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/note_model.dart';

class NoteRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> createNote(NoteModel note) async {
    await _db.collection('notes').doc(note.id).set(note.toMap());
  }

  Stream<List<NoteModel>> getNotes(String userId) {
    return _db
        .collection('notes')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => NoteModel.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> deleteNote(String noteId) =>
      _db.collection('notes').doc(noteId).delete();
}
