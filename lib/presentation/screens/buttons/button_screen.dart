import 'package:flutter/material.dart';

class ButtonScreen extends StatelessWidget {
  ButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Texto de prueba'),
      ),
      body: Placeholder(),
    );
  }
}