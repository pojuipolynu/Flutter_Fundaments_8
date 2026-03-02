import 'package:bluesky/providers/theme_provider.dart';
import 'package:bluesky/widgets/dialogue_result.dart';
import 'package:flutter/material.dart';
import 'package:bluesky/constants/colours.dart';
import 'package:bluesky/constants/routing.dart';

import 'package:bluesky/providers/publication_provider.dart';
import 'package:provider/provider.dart';

import 'package:bluesky/pages/main_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PublicationProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = Provider.of<ThemeProvider>(context).darkMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: darkMode
            ? GlobalColours.secondaryColourDark
            : GlobalColours.secondaryColour,
      ),
      initialRoute: AppPages.welcome.path,
      onGenerateRoute: (settings) {
        if (settings.name == AppPages.commentResult.path) {
          final args = settings.arguments as bool? ?? false;
          return MaterialPageRoute(
            builder: (context) => DialogueBlockResult(wasConfirmed: args),
          );
        }
        if (settings.name == AppPages.welcome.path) {
          return MaterialPageRoute(builder: (context) => const BlueskyHome());
        }
        return null;
      },
    );
  }
}
