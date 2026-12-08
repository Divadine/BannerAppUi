import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'delete_account_dialog.dart';
import 'delete_account_provider.dart';

class DeleteAccountScreen  extends ConsumerStatefulWidget{
  const DeleteAccountScreen({super.key});


  @override
  ConsumerState<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {

  late final String selectedReason;
  final TextEditingController otherController = TextEditingController();

  List<String> reasons = [
    'I no longer need this app','I am not satisfied with the designs','I am facing technical issues',
    'I am facing payment issues','I am not satisfied with the service','Other'
  ];

  @override
  void dispose() {
    otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    final state = ref.watch(deleteAccountProvider);
    final notifier = ref.read(deleteAccountProvider.notifier);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Delete Account',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        spacing: 10,
        children: [
          AppIconWidget(assetPath: AssetImages.danger),

          AppText(text: 'Delete Account',fontSize: 16,fontWeight: FontWeight.w600,),

          AppText(
              text: 'Your account will be deactivated first and permanently deleted after 30 days.'
                  ' You can restore your account anytime within this period by logging in '
                  'with your registered mobile number.',
            fontWeight: FontWeight.w400,fontSize: 14,
            color: AppColors.greyText,textAlign: TextAlign.center,
          ),

          SizedBox(height: 10,),
          Container(
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                
                AppText(text: 'Reason for Leaving?',fontSize: 14,fontWeight: FontWeight.w500,),

                ...reasons.map((v) {
                  return RadioListTile<String>(
                    value: v,
                    onChanged: (e) => notifier.reasonSelected(e),
                    groupValue: state.reason,
                    title: AppText(text: v,fontWeight: FontWeight.w400,fontSize: 14,),
                    activeColor: AppColors.button,
                    visualDensity: VisualDensity(vertical: -3),
                    contentPadding: EdgeInsets.zero,


                  );
                }),

                if(state.reason == 'Other')
                  AppTextField(
                    hintText: 'Write your reasons here',
                    textController: otherController,
                    onChange: (v){},
                    onSubmit: (v) { },
                    borderRadius: BorderRadius.circular(12),
                  ).pad()

              ],
            ).pad(),
          ),

          CheckboxListTile(
              value: state.checked,
              onChanged: notifier.checkBox,
          tileColor: Colors.transparent,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: AppColors.button,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,

            fillColor: WidgetStateProperty.all(Colors.transparent),
            checkColor: AppColors.greenColor,
            side: WidgetStateBorderSide.resolveWith((states) {
              return BorderSide(
                color: AppColors.greyText,
                width: 1.5,
              );
            }),
            visualDensity: const VisualDensity(vertical: -3,horizontal: -4),
            title: AppText(
              text: "I understand that my account will be permanently "
                  "deleted after 30 days if I don't restore it.",
              fontSize: 12,

              fontWeight: FontWeight.w400,
              textAlign: TextAlign.start,
              color: AppColors.greyText,
            ),
          ),

          AppButton(
              title: 'Continue',
            onTap: () async {
              if (state.reason == null) return;
              if (!state.checked) return;
              await notifier.submit(otherController.text.trim());
              if (!context.mounted) return;
             AppDialogue.showPopup(
                 context: context,
                 content: DeleteAccountDialog()
             );
            },
              bgColor: AppColors.religionColor,
              radius: BorderRadius.circular(12),
          ).pad()



        ],
      ).pad(),
    );
  }
}