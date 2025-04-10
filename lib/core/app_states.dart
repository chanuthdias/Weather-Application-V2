// core/app_states.dart
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:weather_app_v2/core/storage.dart';

class AppStates with ChangeNotifier {
  User? _user;
  bool _isSplash = true;

  User? get user => _user;
  bool get isLogin => _user != null;
  bool get isSplash => _isSplash;

  set user(User? value) {
    _user = value;
    if (value != null) {
      AppStorageServiceProvider.instance
          .setString('session', jsonEncode(value.toJson()))
          .ignore();
    } else {
      AppStorageServiceProvider.instance.remove('session').ignore();
    }
    notifyListeners();
  }

  set isSplash(bool value) {
    _isSplash = value;
    notifyListeners();
  }

  Future<void> onAppStart() async {
    await AppStorageServiceProvider.initialize();
    final userValue = AppStorageServiceProvider.instance.getString('session');
    if (userValue != null && userValue.isNotEmpty) {
      try {
        _user = User.fromJson(jsonDecode(userValue));
      } catch (e) {
        log('Error parsing user data: $e');
        await AppStorageServiceProvider.instance.remove('session');
      }
    }
    _isSplash = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _user = null;
    await AppStorageServiceProvider.instance.remove('session');
    notifyListeners();
  }
}

class User {
  String? name;
  String? email;
  String? password;

  User({this.name, this.email, this.password});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    return data;
  }

  @override
  String toString() {
    return toJson().toString();
  }
}
