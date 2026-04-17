import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/presentation%20/auth/models/user_model.dart';
import 'package:todo_list/features/presentation%20/auth/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<void> registerUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('${user.email}_name', user.name);
    await prefs.setString('${user.email}_password', user.password);
  }

  @override
  Future<UserModel?> getUser(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('${email}_name');
    final password = prefs.getString('${email}_password');

    if (name != null && password != null) {
      return UserModel(name: name, email: email, password: password);
    }
    return null;
  }
}
