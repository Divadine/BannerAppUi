
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/features/notification/model/notifiaction_model.dart';

final List<NotificationModel> notificationData =[

  NotificationModel(
      id: '1',
      icon: AssetImages.gallery,
      title: 'Your banner preview is ready!',
      subtitle: 'Your birthday banner design is ready for review.',
    datetime: '10:30 AM',
    isViewed: false,
  ),

  NotificationModel(
    id: '2',
    icon: AssetImages.chatBanner,
    title: 'Your banner preview is ready!',
    subtitle: 'Your birthday banner design is ready for review.',
    datetime: '10:30 AM',
    isViewed: false,
  ),
  NotificationModel(
    id: '3',
    icon: AssetImages.correction,
    title: 'Your banner preview is ready!',
    subtitle: 'Your birthday banner design is ready for review.',
    datetime: '10:30 AM',
    isViewed: false,
  ),

  NotificationModel(
    id: '3',
    icon: AssetImages.correction,
    title: 'Your banner preview is ready!',
    subtitle: 'Your birthday banner design is ready for review.',
    datetime: '10:30 AM',
    isViewed: true,
  ),
];