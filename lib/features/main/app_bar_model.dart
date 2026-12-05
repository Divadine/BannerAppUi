import 'package:flutter/cupertino.dart';

class AppBottomNavItem  {
  final Widget Function(Color color) icon;
  final String label;
  const AppBottomNavItem ({ required this.label, required this.icon});
}