import 'dart:ui';

class OrderAction {
  final String label;
  final String icon;
  final bool enabled;
  final bool showDot;
  final VoidCallback onTap;

  const OrderAction({
    required this.label,
    required this.icon,
    required this.onTap,
    this.enabled = true,
    this.showDot = false,
  });
}