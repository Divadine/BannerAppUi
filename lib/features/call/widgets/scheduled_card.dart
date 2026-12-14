import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/call/enum/status_call.dart';
import 'package:banner_app/features/call/model/call_model.dart';
import 'package:flutter/cupertino.dart';

class ScheduleCard extends StatefulWidget {
  final CallSchedule data;
  const ScheduleCard({super.key, required this.data});

  @override
  State<ScheduleCard> createState() => _ScheduleCardState();
}

class _ScheduleCardState extends State<ScheduleCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final s = CallScheduleView(d.status);

    return Container(
      decoration: BoxDecoration(
        color: s.bgColor,
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => isExpanded = !isExpanded),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 7,
                  children: [
                    AppIconWidget(assetPath: AssetImages.timer, size: 15),
                    Expanded(
                      child: AppText(
                        text: s.title,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: s.titleColor,
                      ),
                    ),
                    AppIconWidget(
                      assetPath: isExpanded ? AssetImages.dropUp : AssetImages.dropDown,
                    ),
                  ],
                ).pad(),

                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        text: '${d.date} · ${d.slot}',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Container(
                      padding:  EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.textFieldBorder, width: 2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: AppText(
                        text: d.id,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.button,
                      ).pad(),
                    ),
                  ],
                ).pad(),
              ],
            ),
          ),
          if (isExpanded) expandedBody(d,),
        ],
      ),
    );
  }

  Widget expandedBody(CallSchedule d, ) {
    final s = CallScheduleView(d.status);
    final footer = s.footerText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(text: 'Correction Details', fontSize: 16, fontWeight: FontWeight.w500).padLeft(),
        const SizedBox(height: 10),
        whiteBox(child: AppText(text: d.details, fontSize: 12, fontWeight: FontWeight.w400)),

        const SizedBox(height: 10),
        AppText(text: 'Reference Image', fontSize: 16, fontWeight: FontWeight.w500).padLeft(),
        const SizedBox(height: 10),
        whiteBox(
          child: Row(
            spacing: 10,
            children: [
              AppIconWidget(assetPath: AssetImages.photoUpload),
              Expanded(child: AppText(text: d.fileName, fontSize: 14, fontWeight: FontWeight.w400)),
            ],
          ),
        ),

        if (s.showDateTime)
          Row(
            children: [
              Expanded(child: labelValue('Preferred Date', d.date)),
              const SizedBox(width: 12),
              Expanded(child: labelValue('Preferred Time', d.confirmedTime.isEmpty ? d.slot : d.confirmedTime)),
            ],
          ).pad(),


        if (s.showMeeting)
          whiteBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Row(
                    spacing: 10,
                    children: [
                  AppIconWidget(assetPath: AssetImages.video),
                  AppText(text: 'Call Meeting', fontSize: 14, fontWeight: FontWeight.w500),
                ]
                ),
                AppText(
                  text: 'Join at your scheduled time',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.greyText,
                ),
                AppButton(title: 'Join Meeting', onTap: () {}),
              ],
            ),
          ),

        if (footer != null) ...[
          const SizedBox(height: 10),
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppText(
                text: footer,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.greyText,
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
      ],
    );
  }

  Widget whiteBox({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }

  Widget labelValue(String label, String value){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        AppText(text: label, fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.black),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: AppText(text: value, fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}