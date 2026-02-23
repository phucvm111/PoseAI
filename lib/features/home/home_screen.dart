import 'package:flutter/material.dart';
import 'package:pose_ai/l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.home)),
      body: const Center(child: Text('Home content')),
    );
  }
}
