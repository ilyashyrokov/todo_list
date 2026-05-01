import 'package:flutter/material.dart';
import 'package:todo_list/features/desks/domain/entities/desk_item.dart';
import 'package:todo_list/features/desks/data/repositories/desk_repository.dart';
import 'package:uuid/uuid.dart';

class DeskProvider with ChangeNotifier {
  final DeskRepository _repository;
  final _uuid = const Uuid();

  DeskProvider(this._repository);

  List<DeskItem> _desks = [];

  List<DeskItem> get desks => _desks;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> loadDesks(String email) async {
    _isLoading = true;
    notifyListeners();

    _desks = await _repository.loadDesks(email);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addDesk(String email, String text) async {
    final newDesk = DeskItem(id: _uuid.v4(), text: text);
    _desks.add(newDesk);
    await _repository.saveDesks(email, _desks);
    notifyListeners();
  }

  Future<void> updateDesk(String email, String id, String newText) async {
    final index = _desks.indexWhere((desk) => desk.id == id);
    if (index != -1) {
      _desks[index] = DeskItem(id: id, text: newText);
      await _repository.saveDesks(email, _desks);
      notifyListeners();
    }
  }

  Future<void> deleteDesk(String email, String id) async {
    _desks.removeWhere((desk) => desk.id == id);
    await _repository.saveDesks(email, _desks);
    notifyListeners();
  }
}
