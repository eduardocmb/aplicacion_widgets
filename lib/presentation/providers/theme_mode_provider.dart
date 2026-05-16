import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/legacy.dart';
import 'package:widgets_app/config/themes/app_theme.dart';

final themeModeProvider = StateProvider<bool>((ref) => false);
//colores inmutables
final colorListProvider = Provider((ref) => colorList);
final colorThemeProvider = StateProvider<int>((ref) => 0);