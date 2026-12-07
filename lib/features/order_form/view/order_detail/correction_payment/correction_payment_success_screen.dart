import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CorrectionPaymentSuccessScreen  extends ConsumerStatefulWidget{
  const CorrectionPaymentSuccessScreen({super.key});


  @override
  ConsumerState<CorrectionPaymentSuccessScreen> createState() => _CorrectionPaymentSuccessScreenState();

}

class _CorrectionPaymentSuccessScreenState extends ConsumerState<CorrectionPaymentSuccessScreen> {

  @override
  Widget build(BuildContext context){

    return Scaffold(

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.loginGr1, AppColors.loginGr2],
          ),
        ),
        child: Column(
          spacing: 10,
          children: [
            SizedBox(height: 100,),
            Center(child: AppIconWidget(assetPath: AssetImages.ordersuccess)),
            AppText(
              text: 'Your correction payment has been completed successfully. Your requested changes will now be processed.',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
              textAlign: TextAlign.center,
            ).pad(),

            AppText(text: '₹100',fontSize: 24,fontWeight: FontWeight.w600,color: AppColors.white),
            AppText(
                text: 'Advance Payment Successful',
              fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.white,
            ),


            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                spacing: 15,
                children: [
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Date & Time',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '26 Oct 2026 10:24 PM',fontWeight: FontWeight.w400,fontSize: 14,)
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Amount Paid',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '₹ 200',fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greenColor,)
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Payment Method',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: 'UPI',fontWeight: FontWeight.w400,fontSize: 14,)
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Corrections Paid',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '2',fontWeight: FontWeight.w400,fontSize: 14,)
                    ],
                  ),
                  SizedBox(height: 10,),
                ],
              ).pad(10),

            ).pad(),


            AppButton(
                title:'Continue to correction' ,
                onTap: (){
                  AppRoutes.pop();
                },
              radius: BorderRadius.circular(12),
              bgColor: AppColors.white,
              textColor: AppColors.button,
            ).pad(),

            AppButton(
              title:'Back to Home' ,
              onTap: (){
                AppRoutes.pushNamed(AppRoutes.mainScreen);
              },
              radius: BorderRadius.circular(12),
              textColor: AppColors.white,
              border: Border.all(color: AppColors.white),
              bgColor: Colors.transparent,
            ).pad(),

          ],
        ).pad(),
      ),
    );
  }
}