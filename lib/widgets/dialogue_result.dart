import 'package:flutter/material.dart';
import 'package:bluesky/constants/dimensions.dart';


class DialogueBlockResult extends StatelessWidget {
  final bool wasConfirmed;

  const DialogueBlockResult({super.key, required this.wasConfirmed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              wasConfirmed ? Icons.check_circle : Icons.cancel,
              color: wasConfirmed ? Colors.green : Colors.red,
              size: 80,
            ),
            Text(wasConfirmed ? "No comments for you" : "Right, no bothering people"),
            GlobalDimensions().middleGap,
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
