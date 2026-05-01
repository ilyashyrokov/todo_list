import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/core/models/user_model.dart';
import 'package:todo_list/features/auth/data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;

  AuthProvider(this.repository);

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String? _userName;

  String? get userName => _userName;

  String? _userEmail;

  String? get userEmail => _userEmail;

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future<void> signUp(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await repository.registerUser(
      UserModel(name: name, email: email, password: password),
    );

    _userName = name;
    _userEmail = email;
    _isLoggedIn = true;
    await _saveLoginState(true, email);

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
      _userEmail = user.email;
      _isLoggedIn = true;
      await _saveLoginState(true, email);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> _saveLoginState(bool isLoggedIn, [String? email]) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', isLoggedIn);
    if (email != null) {
      await prefs.setString('currentUserEmail', email);
    } else if (!isLoggedIn) {
      await prefs.remove('currentUserEmail');
    }
  }

  Future<void> loadLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    if (_isLoggedIn) {
      _userEmail = prefs.getString('currentUserEmail');
      if (_userEmail != null) {
        final user = await repository.getUser(_userEmail!);
        if (user != null) {
          _userName = user.name;
        }
      }
    }
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('currentUserEmail');
    _isLoggedIn = false;
    _userName = null;
    _userEmail = null;
    notifyListeners();
  }
}
