import 'package:flutter/material.dart';

class ThemeChanger with ChangeNotifier {
  var _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void setTheme(ThemeMode? mode) {
  _themeMode = mode!;            // jo select ho wahi set ho
  notifyListeners();
}


  }
