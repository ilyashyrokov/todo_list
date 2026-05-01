import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/prayers/domain/entities/prayer_item.dart';
import 'package:todo_list/features/prayers/data/models/prayer_item_model.dart';
import 'prayer_repository.dart';

class PrayerRepositoryImpl implements PrayerRepository {
  static const String _keyPrefix = 'prayers_';

  String _getPrefsKey(String email, String deskId) {
    return '$_keyPrefix${email}_$deskId';
  }

  @override
  Future<void> savePrayers(
    String email,
    String deskId,
    List<PrayerItem> prayers,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      prayers.map((prayer) => PrayerItemModel.fromEntity(prayer).toMap()).toList(),
    );
    await prefs.setString(_getPrefsKey(email, deskId), encodedData);
  }

  @override
  Future<List<PrayerItem>> loadPrayers(String email, String deskId) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_getPrefsKey(email, deskId));
    if (encodedData == null) return [];

    final List<dynamic> decodedData = json.decode(encodedData);
    return List<PrayerItem>.from(
      decodedData.map((item) => PrayerItemModel.fromMap(item)),
    );
  }
}
