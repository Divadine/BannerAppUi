import 'dart:ui';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

enum RequestStatus {
  inProgress,
  cancellationRequested,
  cancelled,
  completed,
  cancelledByAdmin,
  approved,
  accessexpired
}

extension RequestStatusX on RequestStatus {
  String get label {
    switch (this) {
      case RequestStatus.inProgress:
        return 'In Progress';
      case RequestStatus.cancellationRequested:
        return 'Cancellation requested';
      case RequestStatus.cancelled:
        return 'Cancelled';
      case RequestStatus.cancelledByAdmin:
        return 'Cancelled By Admin';
      case RequestStatus.completed:
        return 'Completed';
      case RequestStatus.approved:
        return 'Approved';
      case RequestStatus.accessexpired:
        return 'Access Expired';
    }
  }


  Color get color {
    switch (this) {
      case RequestStatus.inProgress:
        return AppColors.redBorder;
      case RequestStatus.cancellationRequested:
        return AppColors.redBorder;
      case RequestStatus.cancelled:
      case RequestStatus.cancelledByAdmin:
        return AppColors.redBorder;
      case RequestStatus.completed:
        return AppColors.greenColor;
      case RequestStatus.approved:
        return AppColors.greenColor;
      case RequestStatus.accessexpired:
        return AppColors.redBorder;
    }
  }
}