import 'dart:convert';

class Journal {
  final String id;
  final String title;
  final String content;
  final String mood;
  final DateTime createDate;
  final DateTime modifiedDate;
  final List<String> tags;
  final String faithType;
  final String? relatedContentId;
  final List<String> reflectionPrompts;
  final Map<String, String> reflectionAnswers;

  Journal({
    required this.id,
    required this.title,
    required this.content,
    required this.mood,
    required this.createDate,
    required this.modifiedDate,
    required this.tags,
    required this.faithType,
    this.relatedContentId,
    required this.reflectionPrompts,
    required this.reflectionAnswers,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'mood': mood,
      'createDate': createDate.toIso8601String(),
      'modifiedDate': modifiedDate.toIso8601String(),
      'tags': jsonEncode(tags),
      'faithType': faithType,
      'relatedContentId': relatedContentId,
      'reflectionPrompts': jsonEncode(reflectionPrompts),
      'reflectionAnswers': jsonEncode(reflectionAnswers),
    };
  }

  factory Journal.fromMap(Map<String, dynamic> map) {
    return Journal(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      mood: map['mood'],
      createDate: DateTime.parse(map['createDate']),
      modifiedDate: DateTime.parse(map['modifiedDate']),
      tags: List<String>.from(jsonDecode(map['tags'])),
      faithType: map['faithType'],
      relatedContentId: map['relatedContentId'],
      reflectionPrompts: List<String>.from(jsonDecode(map['reflectionPrompts'])),
      reflectionAnswers: Map<String, String>.from(jsonDecode(map['reflectionAnswers'])),
    );
  }
}
