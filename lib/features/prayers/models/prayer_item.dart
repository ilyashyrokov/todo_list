import 'dart:convert';

import 'package:flutter/material.dart';

class PrayerItem {
  final String id;
  final Key deskKey;
  final String text;

  PrayerItem({required this.id, required this.text, required this.deskKey});

  Map<String, dynamic> toMap() {
    // Для сохранения Key в SharedPreferences, если это ValueKey, мы можем сохранить его значение
    String keyString = '';
    if (deskKey is ValueKey) {
      keyString = (deskKey as ValueKey).value.toString();
    }
    return {
      'id': id,
      'text': text,
      'deskKey': keyString,
    };
  }

  factory PrayerItem.fromMap(Map<String, dynamic> map) {
    return PrayerItem(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      deskKey: ValueKey(map['deskKey'] ?? ''),
    );
  }

  String toJson() => json.encode(toMap());

  factory PrayerItem.fromJson(String source) =>
      PrayerItem.fromMap(json.decode(source));
}
