import 'dart:convert';

import 'package:flutter/material.dart';

class PrayerItem {
  final String id;
  final String deskId;
  final String text;

  PrayerItem({required this.id, required this.text, required this.deskId});

  Map<String, dynamic> toMap() {
    String keyString = '';
    if (deskId is ValueKey) {
      keyString = (deskId as ValueKey).value.toString();
    }
    return {'id': id, 'text': text, 'deskId': deskId};
  }

  factory PrayerItem.fromMap(Map<String, dynamic> map) {
    return PrayerItem(
      id: map['id'] ?? '',
      text: map['text'] ?? '',
      deskId: map['deskId'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory PrayerItem.fromJson(String source) =>
      PrayerItem.fromMap(json.decode(source));
}
