import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/desks/domain/entities/desk_item.dart';
import 'package:todo_list/features/desks/data/models/desk_item_model.dart';
import 'desk_repository.dart';

class DeskRepositoryImpl implements DeskRepository {
  static const String _keyPrefix = 'desks_';

  @override
  Future<void> saveDesks(String email, List<DeskItem> desks) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      desks.map((desk) => DeskItemModel.fromEntity(desk).toMap()).toList(),
    );
    await prefs.setString('$_keyPrefix$email', encodedData);
  }

  @override
  Future<List<DeskItem>> loadDesks(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('$_keyPrefix$email');
    if (encodedData == null) return [];

    final List<dynamic> decodedData = json.decode(encodedData);
    // Use List<DeskItem>.from to ensure the list is mutable and of the correct base type
    return List<DeskItem>.from(
      decodedData.map((item) => DeskItemModel.fromMap(item)),
    );
  }
}
