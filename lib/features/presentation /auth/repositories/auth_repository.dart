import 'package:todo_list/features/presentation%20/auth/models/user_model.dart';


abstract class AuthRepository {
  Future<void> registerUser(UserModel user);
  Future<UserModel?> getUser(String email);
}
