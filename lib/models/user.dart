import 'dart:convert';

class User {
  final String id;
  final String name;
  final String faithType;
  final Map<String, bool> preferences;

  User({
    required this.id,
    required this.name,
    required this.faithType,
    required this.preferences,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'faithType': faithType,
      'preferences': jsonEncode(preferences), // 将 Map 转换为 JSON 字符串
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      faithType: map['faithType'],
      preferences: Map<String, bool>.from(jsonDecode(map['preferences'])), // 将 JSON 字符串转换为 Map
    );
  }
}
