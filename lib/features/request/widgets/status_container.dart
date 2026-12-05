import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/data/enum/request_status.dart';
import 'package:flutter/cupertino.dart';

class StatusContainer extends StatelessWidget {
  final RequestStatus status;
  const StatusContainer({super.key, required this.status});


  @override
  Widget build(BuildContext context) {
    final isCompleted = status == RequestStatus.completed;

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: isCompleted ? status.color : status.color.withAlpha(40),
          borderRadius: BorderRadius.circular(8),
        ),
        child: AppText(
          text: status.label,
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: isCompleted ? AppColors.white : status.color,
        ),
      ),
    );
  }

}

