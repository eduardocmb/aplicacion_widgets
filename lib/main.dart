import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/home/home_screen.dart';
import 'config/themes/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme(color: 5, brightness: Brightness.light).getTheme(),
      home: HomeScreen()
    );
  }
}
