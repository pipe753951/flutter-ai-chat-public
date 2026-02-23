import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.link,
    required this.icon,
  });
}

const applicationNavigaionMenuItems = <MenuItem>[
  MenuItem(
    title: 'Nuevo Chat',
    link: '/chat/home',
    icon: Icons.edit_outlined,
  ),
  MenuItem(
    title: 'Dashboard',
    link: '/dashboard',
    icon: Icons.auto_graph_rounded,
  ),
];
