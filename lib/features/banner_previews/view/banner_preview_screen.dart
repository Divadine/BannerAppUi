import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/banner_previews/widgets/call_chat_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BannerPreviewScreen  extends ConsumerStatefulWidget{
  const BannerPreviewScreen({super.key});


  @override
  ConsumerState<BannerPreviewScreen> createState() => _BannerPreviewScreenState();

}

class _BannerPreviewScreenState extends ConsumerState<BannerPreviewScreen> {

  @override
  Widget build(BuildContext context){

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Banner Preview',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.greenShade,
              borderRadius: BorderRadius.circular(12),
            ),
            child: AppText(text: 'Updated',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greenColor,).pad(),
          ).padHorizontal(10)
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
              ),
              child: Column(
                spacing: 10,
                children: [
                  AppCachedNetworkImage(
                      imageUrl:
                      'https://m.media-amazon.com/images/I/A1iHw-DjE-L.jpg',
                    //height: 300,
                    fit: BoxFit.cover,
                  ),
        
                  Row(
                    spacing: 10,
                    children: [
                      AppIconWidget(assetPath: AssetImages.info,color: AppColors.button,),
                      AppText(text: 'Your banner preview is ready!',fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.button,)
                    ],
                  ),
        
                  AppText(
                      text: 'Please review the design carefully. You can approve it or request corrections.',
                    fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,
                  ),
        
                  Align(
                    alignment: Alignment.bottomRight,
                    child: AppText(
                        text: '06 Nov 2026',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,
                    ),
                  ),
        
        
                ],
              ).pad(),
            ),
        
            AppButton(
                title: 'Complete Order',
                onTap: (){
                  AppRoutes.pushNamed(AppRoutes.advancePaymentScreen);
                },
              radius: BorderRadius.circular(12),
            ).pad(),
            AppButton(
              title: 'Request Correction',
              onTap: (){

                AppDialogue.showPopup(
                  showCloseIcon: true,
                    context: context,
                    content: CallChatDialog(
                        onCallTap: (){
                          AppRoutes.pushNamed(AppRoutes.callRequestScreen);
                        },
                        onChatTap: (){}
                    )
                );
              },
              textColor: AppColors.primaryButton,
              bgColor: Colors.transparent,
              border: Border.all(color: AppColors.primaryButton,width: 1.5),
              radius: BorderRadius.circular(12),
            ).pad(),
        
          ],
        ).pad(),
      ),
    );
  }
}