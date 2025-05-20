import 'dart:convert';

class Content {
  final String id;
  final String title;
  final String body;
  final String contentType;
  final String source;
  final List<String> tags;
  final String faithType;
  bool isFavorite;

  Content({
    required this.id,
    required this.title,
    required this.body,
    required this.contentType,
    required this.source,
    required this.tags,
    required this.faithType,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'contentType': contentType,
      'source': source,
      'tags': jsonEncode(tags), // 将 List<String> 转换为 JSON 字符串
      'faithType': faithType,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory Content.fromMap(Map<String, dynamic> map) {
    return Content(
      id: map['id'],
      title: map['title'],
      body: map['body'],
      contentType: map['contentType'],
      source: map['source'],
      tags: List<String>.from(jsonDecode(map['tags'])), // 将 JSON 字符串转换为 List<String>
      faithType: map['faithType'],
      isFavorite: map['isFavorite'] == 1,
    );
  }
}
