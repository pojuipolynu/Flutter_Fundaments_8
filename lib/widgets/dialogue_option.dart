import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';

import 'package:provider/provider.dart';
import 'package:bluesky/providers/theme_provider.dart';

class DialogueBlock extends StatelessWidget {
  final String author;
  const DialogueBlock({super.key, required this.author});

  @override
  Widget build(BuildContext context) {
    final themeMode = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: themeMode.primaryColour.withAlpha(70),
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(
            color: themeMode.secondaryColour,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Answer to $author`s post?"),
              GlobalDimensions().middleGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text("No"),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text("Yeah"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
