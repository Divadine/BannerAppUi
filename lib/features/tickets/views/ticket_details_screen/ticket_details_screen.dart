import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/card_widget.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/step_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TicketDetailsScreen  extends ConsumerStatefulWidget{
  final BannerModel banners;
  const TicketDetailsScreen({super.key, required this.banners});


  @override
  ConsumerState<TicketDetailsScreen> createState() => _TicketDetailsScreenState();
}

class _TicketDetailsScreenState extends ConsumerState<TicketDetailsScreen> {

  @override
  Widget build(BuildContext context){
    final d= widget.banners;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'My Tickets Details  Progress',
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
            CardWidget(
              imageUrl: d.imageUrl,
              title: d.title,
              orderId: d.id,
              priority: d.isPremium ? 'Premium' : 'Normal',
              subTitle: d.subCategory,
              issue: d.issue,
            ).pad(),
        
        
            AppText(
                text: 'Ticket Progress',fontSize: 16,fontWeight: FontWeight.w600,
            ).padLeft(),
        
            OrderProgressCard(currentStep: 2,).pad(),
            AppText(
                text: 'Issue Details',fontSize: 16,fontWeight: FontWeight.w600,
            ).padLeft(),
        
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
        
          ],
        ).pad(),
      ),
    );
  }
}