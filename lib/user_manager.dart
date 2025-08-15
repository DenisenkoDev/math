import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserManager extends ChangeNotifier {
  static const _userNameKey = 'user_name';
  String? _userName;

  String? get userName => _userName;

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_userNameKey);
    notifyListeners();
  }

  Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, name);
    _userName = name;
    notifyListeners();
  }

  bool get isUserNameSet => _userName?.isNotEmpty == true;
}
