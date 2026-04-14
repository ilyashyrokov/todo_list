import 'package:flutter/material.dart';
import 'package:todo_list/features/presentation/auth/models/user_model.dart';
import 'package:todo_list/features/presentation/auth/repositories/auth_repository.dart';


class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;
  AuthProvider(this.repository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> signUp(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await repository.registerUser(UserModel(name: name, email: email, password: password));

    _isLoading = false;
    notifyListeners();
  }


  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final user = await repository.getUser(email);
    _isLoading = false;
    notifyListeners();

    if (user != null && user.password == password) {
      return true;
    }
    return false;
  }
}
