import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/model/iocn_actions.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/card_widget.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/icon_widget.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/order_info_section.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/step_card.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ViewDetailsScreen  extends ConsumerStatefulWidget{

  const ViewDetailsScreen({super.key});


  @override
  ConsumerState<ViewDetailsScreen> createState() => _ViewDetailsScreenState();

}

class _ViewDetailsScreenState extends ConsumerState<ViewDetailsScreen> {

  final bool cancellationByUser =false;
  final bool cancellationByAdmin = true;
  final bool isRefundSuccess = true;

  List<OrderAction> actions = [
    OrderAction(
        label: 'Edit Details',
        icon: AssetImages.editDetail,
        onTap: (){
          AppRoutes.pushNamed(AppRoutes.editDetailsCorrectionScreen);
        },
        showDot: true
    ),
    OrderAction(
        label: 'Downloads',
        icon: AssetImages.download,
        onTap: (){
          // AppRoutes.pushNamed(AppRoutes.downloadsScreen);

        },
        showDot: true
    ),

    OrderAction(
        label: 'Cancellation',
        icon: AssetImages.cancellation,
        onTap: (){
          AppRoutes.pushNamed(AppRoutes.cancellationByUserScreen);
        },
        showDot: true),
    OrderAction(
        label: 'Message',
        icon: AssetImages.chatBanner,
        onTap: (){
          AppRoutes.pushNamed(AppRoutes.chatScreen);
        },
        showDot: true
    ),
    OrderAction(label: 'Call us', icon: AssetImages.callBanner, onTap: (){},showDot: true),
    OrderAction(
        label: 'Correction',
        icon: AssetImages.correction,
        onTap: (){
          AppRoutes.pushNamed(AppRoutes.designCorrectionScreen);
        },
        showDot: true
    ),


  ];
  @override
  Widget build(BuildContext context){
    final banner = ref.watch(selectedBannerProvider);
    //final category = ref.watch(selectedCategoryProvider);
    final second = ref.watch(secondFormProvider);
    final photo = ref.watch(customPhotoProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Order Detail',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
        actions: [
          GestureDetector(
            onTap: (){
              AppRoutes.pushNamed(AppRoutes.ticketsScreen);
            },
              child: AppIconWidget(
                assetPath: AssetImages.ticketsBanner,
              )
          ).padRight(20)
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            CardWidget(
              imageUrl: banner?.imageUrl ?? '',
              localPath: photo,
              title: 'Baby Birthday',
              progress: 0.5,
              orderId: 'ord-001',
              priority: second.priority,
              subTitle: 'birthday',
              imageHeight: 150,
            ).pad(),
            
            


               if(!cancellationByUser)
               GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: actions.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 40,
                        mainAxisExtent: 70,
                    ),
                    itemBuilder: (_,e){
                      final a = actions[e];
                      return IconWidget(
                        icon: a.icon,
                        onTap: a.onTap,
                        label: a.label,
                        showDot: a.showDot,
                      );
                    },
                ).pad(),


            OrderProgressCard(currentStep: 3,).pad(),

            if(cancellationByUser)
              AppText(text: 'Cancellation Information',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),
            if(cancellationByUser)
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Cancellation Id',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                      AppText(text: 'CAT-001',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.black,),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Reason',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                      AppText(text: 'Other',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.black,),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppText(text: 'Description',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                      AppText(text: 'I selected wrong category',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.black,),
                    ],
                  ),
                ],
              ).pad(),

            ).pad(),

            if(cancellationByAdmin)
              AppText(text: 'Cancellation Details',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),

            if(cancellationByAdmin)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      spacing: 8,
                      children: [
                        AppIconWidget(assetPath: AssetImages.timer),
                        AppText(
                          text: 'Why was my order cancelled?',fontSize: 14,fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    AppText(
                      text: 'The design team is unable to proceed with your order due to operational reasons. ',
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyText
                    ),
                  ],
                ).pad(),
              ).pad(),

            if(cancellationByAdmin)
              AppText(text: 'Refund Summary',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),

            if(cancellationByAdmin)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Advance Paid',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: '₹ 1000',fontSize: 15,fontWeight: FontWeight.w500,color: AppColors.black,),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Cancellation Charge (40%)',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: '− ₹400',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.black,),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Refund Amount',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: '− ₹600',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greenColor,),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Refund Status',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: isRefundSuccess ? 'Refunded' : 'Awaiting Approval',fontSize: 12,fontWeight: FontWeight.w400,color: isRefundSuccess ? AppColors.greenColor : Colors.deepOrange,),
                      ],
                    ),


                    if(!isRefundSuccess)
                    Row(
                      spacing: 8,
                      children: [
                        AppIconWidget(assetPath: AssetImages.timer),
                        AppText(
                          text: 'When will I receive my refund?',fontSize: 14,fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        AppIconWidget(assetPath: AssetImages.tickBanner),
                        AppText(
                          text: 'Refund Successfully Completed',fontSize: 14,fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),



                    AppText(
                        text:isRefundSuccess ? 'Your refund has been successfully credited to your original payment method.' :
                        'Your refund will be processed within 5–7 business days after approval and credited to your original payment method.',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyText
                    ),

                  ],
                ).pad(),
              ).pad(),

            if(cancellationByUser)
              AppText(text: 'Refund Information',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),

            if(cancellationByUser)
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Refund Amount',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: '₹ 1000',fontSize: 15,fontWeight: FontWeight.w500,color: AppColors.black,),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        AppText(text: 'Refund Status',fontSize: 16,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                        AppText(text: 'Awaiting Approval',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.black,),
                      ],
                    ),

                    Row(
                      spacing: 8,
                      children: [
                        AppIconWidget(assetPath: AssetImages.timer),
                        AppText(
                          text: 'When will I receive my refund?',fontSize: 14,fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),

                    AppText(
                        text: 'Your refund will be processed within 5–7 business days after approval and credited to your original payment method.',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyText
                    )
                  ],
                ).pad(),
              ).pad(),





            AppText(text: 'Order Information',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),

            OrderInfoSection(),



          ],
        ),
      ),
      bottomNavigationBar:  AppButton(
          prefixIcon: AssetImages.eyeNoBg,
          title: 'Waiting for preview',
          onTap: (){
            AppRoutes.pushNamed(AppRoutes.bannerPreviewScreen);
          }
      ).pad(),
    );
  }
}