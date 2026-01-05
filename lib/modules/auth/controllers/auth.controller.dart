import 'package:flutter/material.dart';
import 'package:my_app_flutter/modules/auth/model/user.dart';

class AuthController extends ChangeNotifier {
  User? _user = User(
    id: '1',
    name: 'Jefferson Almeida',
    email: 'jef.almeida@gmail.com',
  );

  User? get user => _user;
  bool get isAuthenticated => _user != null;

  void login(String name, String email) {
    // Simulate a login process
    _user = User(id: '2', name: name, email: email);
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
