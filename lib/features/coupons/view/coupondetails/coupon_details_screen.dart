import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/order_detail/editdetails/widgets/bulletpoints.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Expand {
index1Expand,index2Expand,none
}

class CouponDetailsScreen  extends ConsumerStatefulWidget{
  final bool isFromForm;
  const CouponDetailsScreen({super.key, this.isFromForm = false,});


  @override
  ConsumerState<CouponDetailsScreen> createState() => _CouponDetailsScreenState();
}

class _CouponDetailsScreenState extends ConsumerState<CouponDetailsScreen> {

    Expand expand = Expand.none;
  // int? indexExpand;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Coupon Details',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body:  SingleChildScrollView(
        child: Column(
          spacing: 10,
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              child: CachedNetworkImage(
                  imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLxoDvtszuH_Vn6gWtGSp-MiMAOzmjYPo-UaV_ovxth9ePg6BaamOcYbQj&s=10',
                fit: BoxFit.cover,
              ),
            ),
        
            AuthChangeText(
                text1: 'Welcome Offer',
                fontSize: 18,
                tappableText: '20% OFF',
                onTap: (){},
              fadeColor: AppColors.greenColor,
            ),
        
            AppText(text: 'Save up to ₹400',fontSize: 18,fontWeight: FontWeight.w500,color: AppColors.greenColor,),
            Container(
              width: double.infinity,
              constraints: BoxConstraints(minHeight: 40),
              decoration: BoxDecoration(
                color: AppColors.chipColor,
                borderRadius: BorderRadius.circular(10)
              ),
              child: AppText(text: 'XYZ00145Z',fontSize: 16,fontWeight: FontWeight.w500,).pad(),
              
            ).pad(),
            
            AppText(text: 'Details',fontSize: 16,fontWeight: FontWeight.w500,),
        
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
              ),
              child: Column(
                children: [
                  Row(
        
                    children: [
                      Expanded(
                        flex: 2,
                          child: AppText(text: 'Offer details',fontSize: 14,fontWeight: FontWeight.w400,)),
                      Expanded(
                        flex: 4,
                        child: AppText(text: 'Get 20% off on selected banner designs designs designs designs',
                          fontSize: 14,fontWeight: FontWeight.w400,maxLine: 2,textAlign: TextAlign.start,),
                      ),
                    ],
                  ).pad(),
        
                  Row(
        
                    children: [
                      Expanded(
                        flex: 2,
                          child: AppText(text: 'Applicable',fontSize: 14,fontWeight: FontWeight.w400,)),
                      Expanded(
                        flex: 4,
                        child: AppText(text: 'Political',
                          fontSize: 14,fontWeight: FontWeight.w400,maxLine: 2,textAlign: TextAlign.start,),
                      ),
                    ],
                  ).pad(),
        
                  Row(
        
                    children: [
                      Expanded(
                        flex:2,
                          child: AppText(text: 'Applicable Sub Category',fontSize: 14,fontWeight: FontWeight.w400,)),
                      Expanded(
                        flex: 4,
                        child: AppText(text: 'Political Leader',
                          fontSize: 14,fontWeight: FontWeight.w400,maxLine: 2,textAlign: TextAlign.start,),
                      ),
                    ],
                  ).pad(),
                  Row(
        
                    children: [
                      Expanded(
                        flex:2,
                          child: AppText(text: 'Valid Until',fontSize: 14,fontWeight: FontWeight.w400,)),
                      Expanded(
                        flex: 4,
                        child: AppText(text: '30 Nov 2026',
                          fontSize: 14,fontWeight: FontWeight.w400,maxLine: 2,textAlign: TextAlign.start,),
                      ),
                    ],
                  ).pad(),
                ],
              )
        
            ),
        
            GestureDetector(
              onTap: (){
                setState(() {
                 expand =  expand == Expand.index1Expand ? Expand.none : Expand.index1Expand;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(text: 'How To Redeem ',fontSize: 16,fontWeight: FontWeight.w500,),
                        AppIconWidget(assetPath: expand == Expand.index1Expand ? AssetImages.dropUp : AssetImages.dropDown),
                      ],


                    ).pad(),

                    if(expand == Expand.index1Expand)
                      Column(
                        children: [
                          bulletText('Choose your preferred banner.'),
                          bulletText('Customize the banner with your details.'),
                          bulletText('Preview your banner before downloading.'),
                          bulletText('Tap Download to get your banner.'),
                          bulletText('Complete the payment if required.'),
                        ],
                      ).pad(),
                  ],
                ),
              ),
            ),

            GestureDetector(
              onTap: (){
                setState(() {
                  expand =  expand == Expand.index2Expand ? Expand.none : Expand.index2Expand;

                });
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(text: 'Terms & Conditions ',fontSize: 16,fontWeight: FontWeight.w500,),
                        AppIconWidget(assetPath: expand == Expand.index2Expand ? AssetImages.dropUp : AssetImages.dropDown),
                      ],


                    ).pad(),

                    if(expand == Expand.index2Expand)
                      Column(
                        children: [
                          bulletText('Valid for one time use only.'),
                          bulletText('Minimum order value must be met.'),
                          bulletText('Cannot be combined with other offers.'),
                          bulletText('Valid only until the expiry date.'),
                          bulletText('No cash exchange or refund for unused coupons.'),
                        ],
                      ).pad(),
                  ],
                ),
              ),
            ),

        
          ],
        ).pad(),
      ),


      bottomNavigationBar: widget.isFromForm ?
      AppButton(
        title: 'Apply Coupon',
        onTap: () {  },
        radius: BorderRadius.circular(12),
        bgColor: Colors.transparent,
        textColor: AppColors.religionColor,
        border: Border.all(color: AppColors.button),
      ).pad() : null
    );

  }
}