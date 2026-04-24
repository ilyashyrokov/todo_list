import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/presentation%20/desks/models/desk_item.dart';

class DeskStorage {
  static const String _keyPrefix = 'desks_';

  Future<void> saveDesks(String email, List<DeskItem> desks) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      desks.map((desk) => desk.toMap()).toList(),
    );
    await prefs.setString('$_keyPrefix$email', encodedData);
  }

  Future<List<DeskItem>> loadDesks(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('$_keyPrefix$email');
    if (encodedData == null) return [];

    final List<dynamic> decodedData = json.decode(encodedData);
    return decodedData.map((item) => DeskItem.fromMap(item)).toList();
  }


  Future<void> updateDesk(String email, DeskItem updatedDesk) async {
    List<DeskItem> desks = await loadDesks(email);
    final index = desks.indexWhere((desk) => desk.id == updatedDesk.id);

    if (index != -1) {
      desks[index] = updatedDesk;
      await saveDesks(email, desks);
    }
  }
}
