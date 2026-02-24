import 'package:hive/hive.dart';
part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  String subject;

  @HiveField(3)
  DateTime createdAt;

  NoteModel({
    required this.title,
    required this.description,
    required this.subject,
    required this.createdAt,
  });

  // Optional: JSON serialization (useful for APIs)
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      subject: json['subject'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'subject': subject,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Optional: copyWith for updating easily
  NoteModel copyWith({
    String? title,
    String? description,
    String? subject,
    DateTime? createdAt,
  }) {
    return NoteModel(
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}