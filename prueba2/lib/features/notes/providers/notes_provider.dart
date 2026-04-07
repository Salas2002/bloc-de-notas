import 'package:flutter/material.dart';
import '../data/note_repository.dart';
import '../data/models/note_model.dart';

class NotesProvider with ChangeNotifier {
  final NoteRepository _repo;
  List<NoteModel> _notes = [];
  bool _loading = false;

  List<NoteModel> get notes => _notes;
  bool get loading => _loading;

  NotesProvider(this._repo);

  void subscribe(String userId) {
    _repo.getNotes(userId).listen((notes) {
      _notes = notes;
      _loading = false;
      notifyListeners();
    });
  }

  Future<void> addNote(NoteModel note) async {
    _loading = true;
    notifyListeners();
    await _repo.createNote(note);
    _loading = false;
    notifyListeners();
  }

  Future<void> deleteNote(String id) => _repo.deleteNote(id);
}
