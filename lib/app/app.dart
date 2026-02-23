import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pose_ai/l10n/app_localizations.dart';

import 'router.dart';

class PoseAiApp extends StatelessWidget {
  const PoseAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = createRouter();  // hàm nằm trong router.dart

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,

      // i18n
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('vi'),
      ],

      // theme đơn giản (sau có thể chuyển sang AppTheme riêng)
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
