import 'package:flutter/material.dart';

class SettingsController extends ChangeNotifier {
  bool isDark = false;
  bool notificationsEnabled = true;
  String locale = 'en';

  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }

  void toggleLanguage() {
    locale = (locale == 'en') ? 'ar' : 'en';
    notifyListeners();
  }

  void toggleNotifications() {
    notificationsEnabled = !notificationsEnabled;
    notifyListeners();
  }
}
