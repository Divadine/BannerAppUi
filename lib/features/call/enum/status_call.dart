import 'dart:ui';

import 'package:banner_app/core/themes/app_colors.dart';

enum CallStatus { awaitingConfirmation, callConfirmed, callCompleted, callRejected }


class CallScheduleView {
  final CallStatus status;
  const CallScheduleView(this.status);

  String get title {
    switch (status) {
      case CallStatus.awaitingConfirmation: return 'Awaiting Confirmation';
      case CallStatus.callConfirmed:        return 'Call Confirmed';
      case CallStatus.callCompleted:        return 'Call Successfully Completed';
      case CallStatus.callRejected:         return 'Call Cancelled';
    }
  }

  Color get bgColor {
    switch (status) {
      case CallStatus.awaitingConfirmation: return AppColors.orangeLightShade;
      case CallStatus.callConfirmed:        return AppColors.greenShade;
      case CallStatus.callCompleted:        return AppColors.greenShade;
      case CallStatus.callRejected:         return AppColors.redShade;

    }
  }

  Color get titleColor {
    switch (status) {
      case CallStatus.awaitingConfirmation: return AppColors.businessColor;
      case CallStatus.callConfirmed:        return AppColors.greenColor;
      case CallStatus.callCompleted:        return AppColors.greenColor;
      case CallStatus.callRejected:         return AppColors.redBorder;
    }
  }

  String? get footerText {
    switch (status) {
      case CallStatus.awaitingConfirmation:
        return 'Our team will confirm the Correction call time';
      case CallStatus.callConfirmed:
        return null;
      case CallStatus.callCompleted:
        return 'Your correction call is complete. Thank you!';
      case CallStatus.callRejected:
        return 'Your correction call was cancelled because you did not attend the scheduled meeting. Please schedule another meeting.';
    }
  }

  bool get showDateTime => status != CallStatus.awaitingConfirmation;
  bool get showMeeting  => status == CallStatus.callConfirmed;
}