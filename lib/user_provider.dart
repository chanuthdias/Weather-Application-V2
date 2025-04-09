// providers/user_provider.dart
import 'package:flutter/material.dart';

// user provider
class UserProvider with ChangeNotifier {
  User? _user;

  User? get user => _user;

  void setUser(User user) {
    _user = user;
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }
}

// user model
class User {
  final String name;
  final String email;
  final String password;

  User({required this.name, required this.email, required this.password});
}
