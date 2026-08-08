import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import '../features/splash/splash_page.dart';

class MaduraStoreApp extends StatelessWidget {
  const MaduraStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MADURA STORE',
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
