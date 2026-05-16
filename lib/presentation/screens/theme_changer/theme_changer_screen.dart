import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/themes/app_theme.dart';
import 'package:widgets_app/presentation/providers/theme_mode_provider.dart';

class ThemeChangerScreen extends ConsumerWidget {
  const ThemeChangerScreen({super.key});
  static const String name = 'theme_changer_screen';

  @override
  Widget build(BuildContext context, ref) {
    final isDarkMode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Changer'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeModeProvider.notifier).state = !isDarkMode;
            },
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: _ListViewOfColors(isDarkMode: isDarkMode),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pop();
        },
        child: Icon(Icons.arrow_back),
      ),
    );
  }
}

class _ListViewOfColors extends ConsumerWidget {
  const _ListViewOfColors({required this.isDarkMode});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context, ref) {
    return ListView.builder(
      itemCount: colorList.length,
      itemBuilder: (BuildContext context, int index) {
        final color = ref.watch(colorListProvider)[index];
        final colorThemeSelected = ref.watch(colorThemeProvider);
        return 
          RadioGroup(
            groupValue: colorThemeSelected,
            onChanged: (value) {
              ref.read(colorThemeProvider.notifier).state = value!;
            },
            child: Column(
              children: [
                RadioListTile(
                  value: index,
                  title: Text('Este Color', style: TextStyle(color: color)),
                  subtitle: Text('#${color.toARGB32()}'),
                ),
              ],
            ),
          );
      },
    );
  }
}
