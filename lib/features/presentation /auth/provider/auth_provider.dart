import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/features/presentation%20/auth/models/user_model.dart';
import 'package:todo_list/features/presentation%20/auth/repositories/auth_repository.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;

  AuthProvider(this.repository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _userName;
  String? get userName => _userName;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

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
      _userName = user.name;
      _isLoggedIn = true;
      await _saveLoginState(true);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> _saveLoginState(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', isLoggedIn);
  }

  Future<void> loadLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    _isLoggedIn = false;
    _userName = null;
    notifyListeners();
  }
}