import 'package:flutter/material.dart';
import 'package:todo_list/features/prayers/data/models/prayer_item.dart';
import 'package:todo_list/features/prayers/data/repositories/prayer_repository.dart';
import 'package:uuid/uuid.dart';

class PrayerProvider with ChangeNotifier {
  final PrayerRepository _storage = PrayerRepository();
  List<PrayerItem> _prayers = [];
  final _uuid = const Uuid();

  List<PrayerItem> get prayers => _prayers;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> loadPrayers(String email, String deskId) async {
    _isLoading = true;
    notifyListeners();

    _prayers = await _storage.loadPrayers(email, deskId);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addPrayer(String email, String text, String deskId) async {
    final newPrayer = PrayerItem(id: _uuid.v4(), text: text, deskId: deskId);
    _prayers.add(newPrayer);
    await _storage.savePrayers(email, deskId, _prayers);
    notifyListeners();
  }

  Future<void> updatePrayer(
    String email,
    String deskId,
    String id,
    String newText,
  ) async {
    final index = _prayers.indexWhere((prayer) => prayer.id == id);
    if (index != -1) {
      _prayers[index] = PrayerItem(id: id, text: newText, deskId: deskId);
      await _storage.savePrayers(email, deskId, _prayers);
      notifyListeners();
    }
  }

  Future<void> deletePrayer(String email, String deskId, String id) async {
    _prayers.removeWhere((prayer) => prayer.id == id);
    await _storage.savePrayers(email, deskId, _prayers);
    notifyListeners();
  }
}
