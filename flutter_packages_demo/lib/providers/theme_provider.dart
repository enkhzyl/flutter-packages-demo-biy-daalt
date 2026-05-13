import 'package:flutter/foundation.dart';

// provider багцын өөр нэг жишээ: Theme (dark/light) state удирдах.
// Энэ provider нь MaterialApp-ийн themeMode-г өөрчилдөг.
class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}
