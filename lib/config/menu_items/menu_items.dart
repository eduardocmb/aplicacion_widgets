import 'package:flutter/material.dart';
import 'package:widgets_app/presentation/screens/screens.dart';

class MenuItems {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;
  final String name;
  const MenuItems({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
    required this.name,
  });
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Botones',
    subtitle: 'Varios Botones en Flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined,
    name: ButtonScreen.name
  ),
  MenuItems(
    title: 'Tarjetas',
    subtitle: 'Un contenedor estilizado',
    link: '/cards',
    icon: Icons.credit_card,
    name: CardScreens.name,
  ),
];
