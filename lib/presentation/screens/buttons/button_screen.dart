import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/screens.dart';

class ButtonScreen extends StatelessWidget {
  static const String name = 'buttons_screen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buttons Screen')),
      body: const _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => context.pop(),
      ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 20,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, child: Text('Elevated')),
            ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.alarm_add),
              label: Text('Elevated Icon'),
            ),
            FilledButton(onPressed: (){}, child: Text('Filled')),
            FilledButton.icon(onPressed: (){}, icon: Icon(Icons.ac_unit),label: Text('Filled Icon')),
            OutlinedButton(onPressed: (){}, child: Text('Outlined')),
            OutlinedButton.icon(onPressed: (){}, icon: Icon(Icons.escalator),label: Text('Outlined Icon')),
            CustomButton(onTap: (){}, icon: Icon(Icons.css_outlined)),
            CustomButton(onTap: (){}, icon: Icon(Icons.add_card), text: 'Texto Custom',)
          ],
        ),
      ),
    );
  }
}


class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Icon icon;
  const CustomButton({super.key, this.text="", required this.onTap, required this.icon});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return text == '' ? 

     IconButton(
      onPressed: onTap,
      icon:icon,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(colors.primary),
        iconColor: const WidgetStatePropertyAll(Colors.white)
      ),
    )
    :
    ElevatedButton.icon(onPressed: onTap, label: Text(text), icon: icon,);
  }
}