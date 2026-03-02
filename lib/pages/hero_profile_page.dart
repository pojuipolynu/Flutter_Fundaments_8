import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  final String handle;
  final String userImageUrl;
  final String time;

  const ProfilePage({
    super.key,
    required this.username,
    required this.handle,
    required this.userImageUrl,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(username)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GlobalDimensions().bigGap,

            Hero(
              tag: userImageUrl + time,
              child: CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage(userImageUrl),
              ),
            ),

            GlobalDimensions().middleGap,

            Text(username, style: Theme.of(context).textTheme.headlineMedium),
            Text(
              handle,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: themeMode.navIconColour,
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(GlobalDimensions.paddingBig),
              child: Text("Jesus Christ be praised! Hans's come to see us!"),
            ),
          ],
        ),
      ),
    );
  }
}
