import 'package:flutter/material.dart';
import 'package:edemande/l10n/app_localizations.dart';

class HelloTestPage extends StatelessWidget {
  const HelloTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          AppLocalizations.of(context)!.hello, // use the "hello" key
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
    );
  }
}
