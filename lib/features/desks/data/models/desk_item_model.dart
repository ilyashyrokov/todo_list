import 'dart:convert';
import 'package:todo_list/features/desks/domain/entities/desk_item.dart';

class DeskItemModel extends DeskItem {
  DeskItemModel({required super.id, required super.text});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
    };
  }

  factory DeskItemModel.fromMap(Map<String, dynamic> map) {
    return DeskItemModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory DeskItemModel.fromJson(String source) =>
      DeskItemModel.fromMap(json.decode(source));

  factory DeskItemModel.fromEntity(DeskItem entity) {
    return DeskItemModel(id: entity.id, text: entity.text);
  }
}
