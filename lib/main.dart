import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/feature/onboarding/presentation/screen/splash_screen.dart';
import 'package:flutter_application_1/utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      darkTheme: AppTheme.darkTheme(),
      theme: AppTheme.lightTheme(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const SplashScreen(),
    );
  }
}
