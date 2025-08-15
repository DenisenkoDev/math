import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleManager extends ChangeNotifier {
  static const _keyLocale = 'selected_locale';

  Locale? _locale;

  Locale get locale => _locale ?? const Locale('ru');

  LocaleManager() {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_keyLocale);

    if (savedCode != null) {
      _locale = Locale(savedCode);
    } else {
      final systemLocale = PlatformDispatcher.instance.locale;

      if (_isSupported(systemLocale.languageCode)) {
        _locale = Locale(systemLocale.languageCode);
      } else {
        _locale = const Locale('en');
      }
    }

    notifyListeners();
  }

  bool _isSupported(String code) {
    return ['ru', 'en', 'uk'].contains(code);
  }

  Future<void> setLocale(Locale newLocale) async {
    if (_locale == newLocale) return;
    _locale = newLocale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLocale, newLocale.languageCode);
    notifyListeners();
  }
}
