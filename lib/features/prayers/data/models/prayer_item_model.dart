import 'dart:convert';
import 'package:todo_list/features/prayers/domain/entities/prayer_item.dart';

class PrayerItemModel extends PrayerItem {
  PrayerItemModel({
    required super.id,
    required super.text,
    required super.deskId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'deskId': deskId,
    };
  }

  factory PrayerItemModel.fromMap(Map<String, dynamic> map) {
    return PrayerItemModel(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      deskId: map['deskId'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory PrayerItemModel.fromJson(String source) =>
      PrayerItemModel.fromMap(json.decode(source));

  factory PrayerItemModel.fromEntity(PrayerItem entity) {
    return PrayerItemModel(
      id: entity.id,
      text: entity.text,
      deskId: entity.deskId,
    );
  }
}
