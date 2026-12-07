import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DesignCorrectionScreen  extends ConsumerStatefulWidget{
  const DesignCorrectionScreen({super.key});
  @override
  ConsumerState<DesignCorrectionScreen> createState() => _DesignCorrectionScreenState();

}

class _DesignCorrectionScreenState extends ConsumerState<DesignCorrectionScreen> {

  final bool paymentRequired = false;
  final bool isCall = false;
  final bool paymentReceived = false;
  late bool isExpandable = false;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Correction Details',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Request correction',fontSize: 16,fontWeight: FontWeight.w500,),
                      GestureDetector(
                        onTap: (){},
                          child: AppIconWidget(assetPath: AssetImages.dropDown))
                    ]
                  ).pad(),

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.chipColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      spacing: 10,
                      children: [
                        AppIconWidget(assetPath: isCall ? AssetImages.callBanner : AssetImages.chatBanner),
                        Expanded(child: AppText(text: isCall ? 'Call' : 'Message',fontSize: 14,fontWeight: FontWeight.w500,)),
                        AppText(text: '28 Dec 2026', fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.greyText,)

                      ],
                    ).pad(),
                  ).pad(),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Correction 1',fontSize: 14,fontWeight: FontWeight.w400,),
                      Container(
                        decoration: BoxDecoration(
                          color: paymentRequired ? AppColors.businessColor.withOpacity(0.3) : AppColors.greenColor.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                        ),
                        child: AppText(text:paymentRequired ? 'Payment Required' : paymentReceived ? 'Payment Received' : 'Free',color: paymentRequired ? AppColors.businessColor : AppColors.greenColor,fontSize: 14,fontWeight: FontWeight.w400,).padHorizontal(),

                      ).padHorizontal(),
                    ],
                  ).pad(),
                  AppText(
                    text: 'Replaced the main photo and increased the heading size.',
                    fontSize: 14,fontWeight: FontWeight.w400,
                  ).pad(),


                  if(paymentRequired == true)
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(
                          text: 'Estimated time : 30 mins',fontSize: 12,fontWeight: FontWeight.w400,
                      ),

                      AppText(
                          text: '₹ 100'
                      ),
                    ],
                  ).pad(),


                  Divider(endIndent: 1.1,indent: 1.1,color: AppColors.textFieldBorder,thickness: 1.5,),

                  if(paymentReceived == true)
                  Column(
                    spacing: 10,
                    children: [
                      Row(
                        spacing: 10,
                        children: [
                          AppIconWidget(assetPath: AssetImages.tickBanner),
                          AppText(text: 'Payment Successful',fontSize: 14,fontWeight: FontWeight.w500,)
                        ],
                      ).padHorizontal(),
                      AppText(
                          text: 'Your payment of ₹200 has been received successfully.',
                        fontSize: 13,fontWeight: FontWeight.w400,
                      )
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Correction 2',fontSize: 14,fontWeight: FontWeight.w400,),
                      Container(
                        decoration: BoxDecoration(
                          color: paymentRequired ? AppColors.businessColor.withOpacity(0.3) : AppColors.greenColor.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                        ),
                        child: AppText(text:paymentRequired ? 'Payment Completed' : 'Free',color: paymentRequired ? AppColors.businessColor : AppColors.greenColor,fontSize: 14,fontWeight: FontWeight.w400,).padHorizontal(),

                      ).padHorizontal(),
                    ],
                  ).pad(),
                  AppText(
                    text: 'Replaced the main photo and increased the heading size.',
                    fontSize: 14,fontWeight: FontWeight.w400,
                  ).pad(),


                  if(paymentRequired == true)
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(
                          text: 'Estimated time : 30 mins',fontSize: 12,fontWeight: FontWeight.w400,
                        ),

                        AppText(
                            text: '₹ 100'
                        ),
                      ],
                    ).pad(),

                  Divider(endIndent: 1.1,indent: 1.1,color: AppColors.textFieldBorder,thickness: 1.5,),



                  AppText(text: 'Payment Summary',fontWeight: FontWeight.w500,fontSize: 14,).padHorizontal(),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Correction 1',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '₹100',fontWeight: FontWeight.w500,fontSize: 14,)
                    ],
                  ).padHorizontal(),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Correction 2',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '₹100',fontWeight: FontWeight.w500,fontSize: 14,)
                    ],
                  ).padHorizontal(),
                  Divider(endIndent: 1.1,indent: 1.1,color: AppColors.textFieldBorder,thickness: 1.5,),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Total',fontSize: 14,fontWeight: FontWeight.w400,),
                      AppText(text: '₹200',fontWeight: FontWeight.w500,fontSize: 14,)
                    ],
                  ).padHorizontal(),

                  SizedBox(height: 20,),
                  AppButton(
                      title: 'pay ₹200',
                      onTap: (){
                        AppRoutes.pushNamed(AppRoutes.correctionPaymentScreen);
                      },

                  ).padHorizontal(30),
                  SizedBox(height: 30,),
                ],
              ),
            ).pad(),

            AppText(text: 'Previous Correction',fontWeight: FontWeight.w600,fontSize: 15,).padHorizontal(),
            SizedBox(height: 10,),




            Container(
              decoration: BoxDecoration(
                border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: (){
                      setState(() {
                        isExpandable =  !isExpandable;
                      });
                    },
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            AppText(text: '28 Nov 2026',fontSize: 14,fontWeight: FontWeight.w400,),
                            SizedBox(width: 10,),
                            Container(
                              decoration: BoxDecoration(
                                color: paymentRequired ? AppColors.businessColor.withOpacity(0.3) : AppColors.greenColor.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                              ),
                              child: AppText(text:  paymentRequired ? 'Payment Required' : paymentReceived ? 'Payment Completed' : 'Free',color: paymentRequired ? AppColors.businessColor : AppColors.greenColor,fontSize: 14,fontWeight: FontWeight.w400,).padHorizontal(),

                            ),
                            Spacer(),

                            AppIconWidget(assetPath: isExpandable ? AssetImages.dropUp : AssetImages.dropDown)

                          ],
                        ).pad(),

                        if(!isExpandable)
                        AppText(
                          text: '10 corrections',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.greyText,
                        ).pad(),

                        if(!isExpandable)
                        Row(
                          spacing: 10,
                          children: [
                            AppIconWidget(assetPath: AssetImages.chatBanner),
                            AppText(text: 'message',fontSize: 13,fontWeight: FontWeight.w400,)
                          ],
                        ).pad(),
                      ],
                    ),
                  ),

                  if(isExpandable)
                  Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.chipColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          spacing: 10,
                          children: [
                            AppIconWidget(assetPath: isCall ? AssetImages.callBanner : AssetImages.chatBanner),
                            Expanded(child: AppText(text: isCall ? 'Call' : 'Message',fontSize: 14,fontWeight: FontWeight.w500,)),
                            AppText(text: '28 Dec 2026', fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.greyText,)

                          ],
                        ).pad(),
                      ).pad(),

                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          AppText(text: 'Correction 1',fontSize: 14,fontWeight: FontWeight.w400,),
                          Container(
                            decoration: BoxDecoration(
                              color: paymentRequired ? AppColors.businessColor.withOpacity(0.3) : AppColors.greenColor.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                            ),
                            child: AppText(text:paymentRequired ? 'Payment Required' : paymentReceived ? 'Payment Received' : 'Free',color: paymentRequired ? AppColors.businessColor : AppColors.greenColor,fontSize: 14,fontWeight: FontWeight.w400,).padHorizontal(),

                          ).padHorizontal(),
                        ],
                      ).pad(),
                      AppText(
                        text: 'Replaced the main photo and increased the heading size.',
                        fontSize: 14,fontWeight: FontWeight.w400,
                      ).pad(),


                      if(paymentRequired == true)
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            AppText(
                              text: 'Estimated time : 30 mins',fontSize: 12,fontWeight: FontWeight.w400,
                            ),

                            AppText(
                                text: '₹ 100'
                            ),
                          ],
                        ).pad(),


                      Divider(endIndent: 1.1,indent: 1.1,color: AppColors.textFieldBorder,thickness: 1.5,),

                      if(paymentReceived == true)
                        Column(
                          spacing: 10,
                          children: [
                            Row(
                              spacing: 10,
                              children: [
                                AppIconWidget(assetPath: AssetImages.tickBanner),
                                AppText(text: 'Payment Successful',fontSize: 14,fontWeight: FontWeight.w500,)
                              ],
                            ).padHorizontal(),
                            AppText(
                              text: 'Your payment of ₹200 has been received successfully.',
                              fontSize: 13,fontWeight: FontWeight.w400,
                            )
                          ],
                        ),

                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          AppText(text: 'Correction 2',fontSize: 14,fontWeight: FontWeight.w400,),
                          Container(
                            decoration: BoxDecoration(
                              color: paymentRequired ? AppColors.businessColor.withOpacity(0.3) : AppColors.greenColor.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                            ),
                            child: AppText(text:paymentRequired ? 'Payment Completed' : 'Free',color: paymentRequired ? AppColors.businessColor : AppColors.greenColor,fontSize: 14,fontWeight: FontWeight.w400,).padHorizontal(),

                          ).padHorizontal(),
                        ],
                      ).pad(),
                      AppText(
                        text: 'Replaced the main photo and increased the heading size.',
                        fontSize: 14,fontWeight: FontWeight.w400,
                      ).pad(),


                      if(paymentRequired == true)
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            AppText(
                              text: 'Estimated time : 30 mins',fontSize: 12,fontWeight: FontWeight.w400,
                            ),

                            AppText(
                                text: '₹ 100'
                            ),
                          ],
                        ).pad(),
                    ],
                  )



                ],
              ),
            ).pad(),
          ],
        ).pad(),
      ),
    );
  }
}