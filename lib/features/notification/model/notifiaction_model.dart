class NotificationModel {
  final String id;
  final String icon;
  final String title;
  final String subtitle;
  final String? datetime;
  final bool isViewed;
  final DateTime? date;

  const NotificationModel({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.datetime,
     this.isViewed = false,
    this.date,
  });
}
