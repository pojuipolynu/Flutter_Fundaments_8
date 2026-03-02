import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

class CustomAppDrawer extends StatelessWidget {
  final String username;
  final String handle;
  final List<String> userSubscriptions;
  final String userImageUrl;

  const CustomAppDrawer({
    super.key,
    required this.username,
    required this.handle,
    required this.userSubscriptions,
    required this.userImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.9,

      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),

      backgroundColor:themeMode.secondaryColour,

      child: ListView(
        padding: const EdgeInsets.only(top: GlobalDimensions.paddingBig),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: themeMode.secondaryColour,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: GlobalDimensions.userImgSize,
                  backgroundImage: NetworkImage(userImageUrl),
                ),
                Text(username, style: themeMode.boldStyle),
                Text(handle, style: themeMode.simpleStyle),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: userSubscriptions[0],
                        style: themeMode.boldStyle,
                      ),
                      TextSpan(
                        text: " читачі · ",
                        style: themeMode.simpleStyle,
                      ),
                      TextSpan(
                        text: userSubscriptions[1],
                        style: themeMode.boldStyle,
                      ),
                      TextSpan(
                        text: " читаєте",
                        style: themeMode.simpleStyle,
                      ),
                    ],
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.chat_rounded),
            title: Text('Chat', style: themeMode.simpleStyle),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.search_rounded),
            title: Text('Explore', style: themeMode.simpleStyle),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.bookmark_border_rounded),
            title: Text('Saved', style: themeMode.simpleStyle),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.home_filled),
            title: Text('MainPage', style: themeMode.boldStyle),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
