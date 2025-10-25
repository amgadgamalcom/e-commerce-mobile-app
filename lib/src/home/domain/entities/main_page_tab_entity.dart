import 'package:flutter/material.dart';

class MainPageTabEntity {
  final int index;
  final String name;
  final String icon;
  final String activeIcon;
  final Widget child;
  const MainPageTabEntity({
    required this.index,
    required this.name,
    required this.icon,
    required this.activeIcon,
    required this.child,
  });
}
