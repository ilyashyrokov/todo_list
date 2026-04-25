import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/presentation%20/prayers/models/prayer_item.dart';

class PrayerRepository {
  static const String _keyPrefix = 'prayers_';

  String _getPrefsKey(String email, Key deskKey) {
    String keyString = '';
    if (deskKey is ValueKey) {
      keyString = (deskKey as ValueKey).value.toString();
    }
    return '$_keyPrefix${email}_$keyString';
  }

  Future<void> savePrayers(
    String email,
    Key deskKey,
    List<PrayerItem> prayers,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      prayers.map((prayer) => prayer.toMap()).toList(),
    );
    await prefs.setString(_getPrefsKey(email, deskKey), encodedData);
  }

  Future<List<PrayerItem>> loadPrayers(String email, Key deskKey) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_getPrefsKey(email, deskKey));
    if (encodedData == null) return [];

    final List<dynamic> decodedData = json.decode(encodedData);
    return decodedData.map((item) => PrayerItem.fromMap(item)).toList();
  }

  Future<void> updatePrayers(
    String email,
    Key deskKey,
    PrayerItem updatedPrayer,
  ) async {
    List<PrayerItem> prayers = await loadPrayers(email, deskKey);
    final index = prayers.indexWhere((prayer) => prayer.id == updatedPrayer.id);

    if (index != -1) {
      prayers[index] = updatedPrayer;
      await savePrayers(email, deskKey, prayers);
    }
  }
}
