import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleManager extends ChangeNotifier {
  static const String _localeKey = 'app_locale';

  Locale _locale = const Locale('ar');

  Locale get locale => _locale;

  Future<void> loadLocale() async {
    final preferences = await SharedPreferences.getInstance();

    final languageCode = preferences.getString(_localeKey) ?? 'ar';

    _locale = languageCode == 'en'
        ? const Locale('en')
        : const Locale('ar');

    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (locale.languageCode != 'ar' &&
        locale.languageCode != 'en') {
      return;
    }

    _locale = Locale(locale.languageCode);

    notifyListeners();

    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(
      _localeKey,
      locale.languageCode,
    );
  }
}