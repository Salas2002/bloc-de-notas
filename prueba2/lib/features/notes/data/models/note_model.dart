import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String userId;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime? remindAt;

  NoteModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.createdAt,
    this.remindAt,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'title': title,
        'content': content,
        'createdAt': Timestamp.fromDate(createdAt),
        'remindAt': remindAt != null ? Timestamp.fromDate(remindAt!) : null,
      };

  factory NoteModel.fromMap(String id, Map<String, dynamic> map) => NoteModel(
        id: id,
        userId: map['userId'],
        title: map['title'],
        content: map['content'],
        createdAt: (map['createdAt'] as Timestamp).toDate(),
        remindAt: map['remindAt'] != null
            ? (map['remindAt'] as Timestamp).toDate()
            : null,
      );
}
