import 'package:flutter/material.dart';import 'package:todo_list/features/presentation /desks/models/desk_item.dart';
import 'package:todo_list/features/presentation /desks/repositories/desk_repository.dart';

class DeskProvider with ChangeNotifier {
  final DeskStorage _storage = DeskStorage();
  List<DeskItem> _desks = [];

  List<DeskItem> get desks => _desks;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadDesks(String email) async {
    _isLoading = true;
    notifyListeners();

    _desks = await _storage.loadDesks(email);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addDesk(String email, String text) async {
    final newDesk = DeskItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: text,
    );
    _desks.add(newDesk);
    await _storage.saveDesks(email, _desks);
    notifyListeners();
  }

  Future<void> updateDesk(String email, String id, String newText) async {
    final index = _desks.indexWhere((desk) => desk.id == id);
    if (index != -1) {
      _desks[index] = DeskItem(id: id, text: newText);
      await _storage.saveDesks(email, _desks);
      notifyListeners();
    }
  }

  Future<void> deleteDesk(String email, String id) async {
    _desks.removeWhere((desk) => desk.id == id);
    await _storage.saveDesks(email, _desks);
    notifyListeners();
  }
}