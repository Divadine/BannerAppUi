import 'dart:io';

import 'package:banner_app/features/request/data/enum/request_status.dart';

class RequestModal {
  final String orderId;
  final String title;
  final String subtitle;
  final String? imgUrl;

  final RequestStatus status;
  final double? progress;

  const RequestModal({required this.orderId, required this.title, required this.subtitle,  this.imgUrl,  required this.status,  this.progress});

}