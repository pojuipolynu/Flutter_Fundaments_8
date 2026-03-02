import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bluesky/constants/colours.dart';
import 'package:bluesky/constants/text_styles.dart';

class ThemeProvider with ChangeNotifier {
  bool _darkMode = false;
  bool get darkMode => _darkMode;

  Color get primaryColour => _darkMode
      ? GlobalColours.primaryColourDark
      : GlobalColours.primaryColour;

  Color get secondaryColour => _darkMode
      ? GlobalColours.secondaryColourDark
      : GlobalColours.secondaryColour;

  Color get textColour => _darkMode
      ? GlobalColours.textColourDarkTheme
      : GlobalColours.textColourLightTheme;

  Color get shadowTheme => _darkMode
      ? GlobalColours.shadowDarkTheme
      : GlobalColours.shadowLightTheme;

  Color get navIconColour => _darkMode
      ? GlobalColours.navIconColourDark
      : GlobalColours.navIconColour;

  TextStyle get boldStyle => GlobalTextStyles.boldStyle(textColour);
  TextStyle get simpleStyle => GlobalTextStyles.simpleStyle(navIconColour);

  ThemeProvider() {
    loadThemeMode();
  }

  void loadThemeMode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _darkMode = prefs.getBool('darkMode') ?? false;
    notifyListeners();
  }

  void changeThemeMode() {
    _darkMode = !_darkMode;
    saveThemeMode();
    notifyListeners();
  }

  void saveThemeMode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', _darkMode);
  }

}