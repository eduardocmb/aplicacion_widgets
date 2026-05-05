import 'package:flutter/material.dart';

const List<Color> colorList = [
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.orange,
  Colors.purple,
  Colors.yellow,
  Colors.cyan,
  Colors.pink,
  Colors.teal,
  Colors.lime,
];

class AppTheme {
  final int selectedColor;
  final Brightness brightness;

  AppTheme({required int color, required this.brightness})
    : selectedColor = color > 0 && color < colorList.length ? color : 0;

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(
      centerTitle: false,
    ),
  );
}
