import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/presentation/login_screen.dart';
import '../providers/notes_provider.dart';
import '../../../widgets/animated_note_card.dart';
import 'note_editor_screen.dart';

class NotesListScreen extends StatefulWidget {
  @override
  _NotesListScreenState createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  @override
  void initState() {
    super.initState();
    final userId = AuthRepository().currentUser?.uid;
    if (userId != null) context.read<NotesProvider>().subscribe(userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Notas'),
        actions: [
          IconButton(
              icon: Icon(Icons.logout),
              onPressed: () async {
                await AuthRepository().signOut();
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                    (_) => false);
              })
        ],
      ),
      body: Consumer<NotesProvider>(
        builder: (_, provider, __) {
          if (provider.loading && provider.notes.isEmpty)
            return Center(child: CircularProgressIndicator());
          if (provider.notes.isEmpty)
            return Center(child: Text('No hay notas creadas'));
          return ListView.builder(
            itemCount: provider.notes.length,
            itemBuilder: (_, i) => AnimatedNoteCard(
              note: provider.notes[i],
              onDelete: () => provider.deleteNote(provider.notes[i].id),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => NoteEditorScreen())),
        icon: Icon(Icons.add),
        label: Text('Nueva Nota'),
      ),
    );
  }
}
