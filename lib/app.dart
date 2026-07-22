import 'package:flutter/material.dart';
import 'package:homework/design/theme/app_theme.dart';
import 'package:homework/pages/home_page.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.defaultTheme,
      debugShowCheckedModeBanner: false,
      home: HomePage()
    );
  }
}
