import 'package:todo_list/features/desks/domain/entities/desk_item.dart';

abstract class DeskRepository {
  Future<void> saveDesks(String email, List<DeskItem> desks);
  Future<List<DeskItem>> loadDesks(String email);
}
