import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);

    return AppBar(
      backgroundColor: themeMode.secondaryColour,
      elevation: 0,
      automaticallyImplyLeading: false,

      titleSpacing: GlobalDimensions.borderMargin,

      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: Icon(
                  Icons.menu,
                  color: themeMode.navIconColour,
                  size: GlobalDimensions.appBarIconSize,
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),
          Icon(
            Icons.cloud,
            color: themeMode.primaryColour,
            size: GlobalDimensions.appBarIconSize,
          ),

          Consumer<ThemeProvider>(
            builder: (context, postProvider, child) {

              return GestureDetector(
                onTap: () {
                  Provider.of<ThemeProvider>(
                    context,
                    listen: false,
                  ).changeThemeMode();
                },
                child: Icon(
                  themeMode.darkMode ? Icons.sunny : Icons.dark_mode_rounded,
                  color: themeMode.navIconColour,
                  size: GlobalDimensions.appBarIconSize,
                ),
              );
            },
          ),
        ],
      ),

      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: Column(
          children: [
            Container(
              height: GlobalDimensions.dividerHeight,
              width: double.infinity,
              color: themeMode.shadowTheme,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
