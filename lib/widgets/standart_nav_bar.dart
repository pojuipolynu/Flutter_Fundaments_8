import 'package:flutter/material.dart';
import 'package:bluesky/constants/colours.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

class StandartNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const StandartNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final darkMode = Provider.of<ThemeProvider>(context).darkMode;

    return BottomNavigationBar(
      backgroundColor: darkMode
          ? GlobalColours.primaryColourDark
          : GlobalColours.primaryColour,
      currentIndex: currentIndex,
      onTap: onTap,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedFontSize: 0,
      unselectedFontSize: 0,
      items: [
        BottomNavigationBarItem(
          icon: Icon(
            Icons.home_filled,
            color: darkMode
                ? GlobalColours.secondaryColourDark
                : GlobalColours.secondaryColour,
          ),
          label: 'PostPage',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.supervised_user_circle,
            color: darkMode
                ? GlobalColours.secondaryColourDark
                : GlobalColours.secondaryColour,
          ),
          label: 'UserPage',
        ),
      ],
    );
  }
}
