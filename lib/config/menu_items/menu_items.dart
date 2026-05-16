import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;
  const MenuItems({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
  });
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Riverpod Counter',
    subtitle: 'Un simple contador',
    link: '/counter',
    icon: Icons.numbers_outlined,
  ),
  MenuItems(
    title: 'Botones',
    subtitle: 'Varios Botones en Flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined,
  ),
  MenuItems(
    title: 'Tarjetas',
    subtitle: 'Un contenedor estilizado',
    link: '/cards',
    icon: Icons.credit_card,
  ),
  MenuItems(
    title: 'Progresos',
    subtitle: 'Generales y controlados',
    link: '/progress',
    icon: Icons.refresh_rounded,
  ),
  MenuItems(
    title: 'Snackbars y dialogos',
    subtitle: 'Indicadores en pantalla',
    link: '/snackbars',
    icon: Icons.info_outline,
  ),
  MenuItems(
    title: 'Animated Container',
    subtitle: 'Stateful widget animado',
    link: '/animated',
    icon: Icons.check_box_outlined,
  ),
  MenuItems(
    title: 'UI Controls + Tiles',
    subtitle: 'Serie de Controles',
    link: '/ui-controls',
    icon: Icons.car_rental_outlined,
  ),
  MenuItems(
    title: 'Introduccion a la aplicacion',
    subtitle: 'Pequeño tutorial de introduccion',
    link: '/tutorial',
    icon: Icons.accessibility_rounded,
  ),
  MenuItems(
    title: 'Infinite Scroll',
    subtitle: 'ListView.builder infinito',
    link: '/infinite-scroll',
    icon: Icons.list_alt_outlined,
  ),
  MenuItems(
    title: 'theme changer',
    subtitle: 'Cambiar el tema de la aplicacion',
    link: '/themechanger',
    icon: Icons.color_lens_outlined,
  ),
  
];
