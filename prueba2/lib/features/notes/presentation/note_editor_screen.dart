import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../auth/data/auth_repository.dart';
import '../data/models/note_model.dart';
import '../providers/notes_provider.dart';
import '../../../services/notification_service.dart';

class NoteEditorScreen extends StatefulWidget {
  @override
  _NoteEditorScreenState createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  DateTime? _remindDate;
  final _notifService = NotificationService();
  bool _enableAlarm = false;

  void _pickDateTime() async {
    final date = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)));
    if (date != null) {
      final time =
          await showTimePicker(context: context, initialTime: TimeOfDay.now());
      if (time != null) {
        setState(() => _remindDate =
            DateTime(date.year, date.month, date.day, time.hour, time.minute));
      }
    }
  }

  void _saveNote() async {
    final userId = AuthRepository().currentUser?.uid;
    if (userId == null || _titleCtrl.text.isEmpty) return;

    final note = NoteModel(
      id: Uuid().v4(),
      userId: userId,
      title: _titleCtrl.text.trim(),
      content: _contentCtrl.text.trim(),
      createdAt: DateTime.now(),
      remindAt: _enableAlarm ? _remindDate : null,
    );

    await context.read<NotesProvider>().addNote(note);

    if (_enableAlarm && _remindDate != null) {
      await _notifService.scheduleReminder(
        id: note.title.hashCode.abs(),
        title: '🔔 Recordatorio de Nota',
        body: note.title,
        dateTime: _remindDate!,
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Nueva Nota'),
          actions: [IconButton(icon: Icon(Icons.save), onPressed: _saveNote)]),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: _titleCtrl,
                decoration: InputDecoration(
                    labelText: 'Título',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Expanded(
                child: TextField(
                    controller: _contentCtrl,
                    decoration: InputDecoration(
                        labelText: 'Contenido',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12))),
                    maxLines: null,
                    expands: true)),
            SizedBox(height: 16),
            SwitchListTile(
              title: Text('Programar Alarma'),
              value: _enableAlarm,
              onChanged: (v) => setState(() => _enableAlarm = v),
            ),
            if (_enableAlarm) ...[
              ElevatedButton.icon(
                  onPressed: _pickDateTime,
                  icon: Icon(Icons.calendar_today),
                  label: Text(_remindDate == null
                      ? 'Seleccionar Fecha/Hora'
                      : 'Alarma: ${_remindDate.toString()}')),
            ],
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
