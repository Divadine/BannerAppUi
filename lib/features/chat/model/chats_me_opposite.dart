import 'chat_auto_message.dart';

class ChatMessage {
  final String? text;
  final String? myText;
  final String time;


  final String? senderName;
  final String? role;
  final String? avatarUrl;
  final bool isEdited;
  final bool highlighted;

  final List<ChatAction> actions;


  const ChatMessage({
    this.text,
    this.myText,
    required this.time,
    this.senderName,
    this.role,
    this.avatarUrl,
    this.isEdited = false,
    this.highlighted = false,
    this.actions = const [],
  });

  bool get isMine => myText != null;
  String get message => myText ?? text ?? '';
}