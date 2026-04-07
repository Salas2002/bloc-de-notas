import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../features/notes/data/models/note_model.dart';
import '../../core/theme/utils/date_utils.dart';

class AnimatedNoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onDelete;

  const AnimatedNoteCard({required this.note, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      duration: Duration(milliseconds: 400 + (note.title.hashCode % 300)),
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListTile(
          leading: CircleAvatar(child: Icon(Icons.note_alt_outlined)),
          title:
              Text(note.title, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(note.content.length > 50
                  ? '${note.content.substring(0, 50)}...'
                  : note.content),
              SizedBox(height: 4),
              Text('Creada: ${AppDateUtils.formatDateTime(note.createdAt)}',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
              if (note.remindAt != null)
                Text('⏰ Alarma: ${AppDateUtils.formatDateTime(note.remindAt!)}',
                    style: TextStyle(fontSize: 12, color: Colors.orangeAccent)),
            ],
          ),
          trailing: IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: onDelete),
        ),
      ),
    );
  }
}
