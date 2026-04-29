import 'package:todo_list/core/models/user_model.dart';

abstract class AuthRepository {
  Future<void> registerUser(UserModel user);

  Future<UserModel?> getUser(String email);
}
