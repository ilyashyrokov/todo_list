import 'dart:convert';

class DeskItem {
  final String id;
  final String text;

  DeskItem({required this.id, required this.text});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
    };
  }

  factory DeskItem.fromMap(Map<String, dynamic> map) {
    return DeskItem(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory DeskItem.fromJson(String source) => DeskItem.fromMap(json.decode(source));
}
