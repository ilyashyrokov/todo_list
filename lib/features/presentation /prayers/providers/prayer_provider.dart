import 'package:flutter/material.dart';
import 'package:todo_list/features/presentation%20/prayers/models/prayer_item.dart';
import 'package:todo_list/features/presentation%20/prayers/repositories/prayer_repository.dart';

class PrayerProvider with ChangeNotifier {
  final PrayerRepository _storage = PrayerRepository();
  List<PrayerItem> _prayers = [];

  List<PrayerItem> get prayers => _prayers;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> loadPrayers(String email, Key deskKey) async {
    _isLoading = true;
    notifyListeners();

    _prayers = await _storage.loadPrayers(email, deskKey);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addPrayer(String email, String text, Key deskKey) async {
    final newPrayer = PrayerItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: text,
      deskKey: deskKey,
    );
    _prayers.add(newPrayer);
    await _storage.savePrayers(email, deskKey, _prayers);
    notifyListeners();
  }

  Future<void> updatePrayer(
    String email,
    Key deskKey,
    String id,
    String newText,
  ) async {
    final index = _prayers.indexWhere((prayer) => prayer.id == id);
    if (index != -1) {
      _prayers[index] = PrayerItem(id: id, text: newText, deskKey: deskKey);
      await _storage.savePrayers(email, deskKey, _prayers);
      notifyListeners();
    }
  }

  Future<void> deletePrayer(String email, Key deskKey, String id) async {
    _prayers.removeWhere((prayer) => prayer.id == id);
    await _storage.savePrayers(email, deskKey, _prayers);
    notifyListeners();
  }
}
