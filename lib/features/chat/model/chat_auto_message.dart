
import 'dart:ui';

class ChatAction {
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const ChatAction({required this.label, required this.color, this.onTap});
}
