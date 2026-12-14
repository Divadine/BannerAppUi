import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/chat/model/chat_auto_message.dart';
import 'package:banner_app/features/chat/model/chats_me_opposite.dart';
import 'package:flutter/cupertino.dart';


final dummyMessages = [
  const ChatMessage(
    myText: 'Anna, name spelling wrong-ah irukku. "Ramesh" instead of "Rames"',
    time: '10:42 AM',
  ),
  const ChatMessage(
    myText: 'Also photo konjam left side move pannunga',
    time: '10:42 AM',
  ),
  const ChatMessage(
    text: 'Sure, name spelling correct pannuren. Photo-um left side move pannuren.',
    senderName: 'Emily Davis',
    role: 'Designer',
    avatarUrl: 'https://images.pexels.com/photos/34713100/pexels-photo-34713100/free-photo-of-stylish-fashion-model-in-kigali-studio-shot.jpeg?cs=tinysrgb&dpr=1&w=500',
    time: '10:42 AM',
  ),
  const ChatMessage(
    text: 'Noted. Please complete this correction before 2:00 PM.',
    senderName: 'Technologies',
    role: 'Admin',
    isEdited: true,
    highlighted: true,
    time: '10:42 AM',
    avatarUrl: null,
  ),

  ChatMessage(
    text: 'Please review the updated design and confirm whether it is final or requires any further corrections.',
    senderName: 'Technologies',
    role: 'Admin',
    time: '10:42 AM',
    actions: [
      ChatAction(
        label: 'Approve &Finalize',
        color: AppColors.greenColor,
        onTap: () => debugPrint('approve'),
      ),
      ChatAction(
        label: 'Continue to Call',
        color: AppColors.redBorder,
        onTap: () => debugPrint('call'),
      ),
      ChatAction(
        label: 'Request Correction',
        color: AppColors.primaryButton,
        onTap: () => debugPrint('correction'),
      ),
    ],
  ),
];