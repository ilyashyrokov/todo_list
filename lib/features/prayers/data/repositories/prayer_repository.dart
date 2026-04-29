import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/prayers/data/models/prayer_item.dart';

class PrayerRepository {
  static const String _keyPrefix = 'prayers_';

  String _getPrefsKey(String email, String deskId) {
    return '$_keyPrefix${email}_$deskId';
  }

  Future<void> savePrayers(
    String email,
    String deskId,
    List<PrayerItem> prayers,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      prayers.map((prayer) => prayer.toMap()).toList(),
    );
    await prefs.setString(_getPrefsKey(email, deskId), encodedData);
  }

  Future<List<PrayerItem>> loadPrayers(String email, String deskId) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_getPrefsKey(email, deskId));
    if (encodedData == null) return [];

    final List<dynamic> decodedData = json.decode(encodedData);
    return decodedData.map((item) => PrayerItem.fromMap(item)).toList();
  }

  Future<void> updatePrayers(
    String email,
    String deskId,
    PrayerItem updatedPrayer,
  ) async {
    List<PrayerItem> prayers = await loadPrayers(email, deskId);
    final index = prayers.indexWhere((prayer) => prayer.id == updatedPrayer.id);

    if (index != -1) {
      prayers[index] = updatedPrayer;
      await savePrayers(email, deskId, prayers);
    }
  }
}
