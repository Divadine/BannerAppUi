import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/auth_change_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/coupons/data/coupons_data.dart';
import 'package:banner_app/features/coupons/widgets/coupons_widgets.dart';
import 'package:banner_app/features/coupons/widgets/total_savings_coupon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CouponsScreen  extends ConsumerStatefulWidget{
  final bool isFromForm;
  const CouponsScreen({super.key,this.isFromForm = false});


  @override
  ConsumerState<CouponsScreen> createState() => _CouponsScreenState();

}

class _CouponsScreenState extends ConsumerState<CouponsScreen> {

  int selectedIndex = -1;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: widget.isFromForm ? 'Apply Coupon' : 'My Coupons',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),


      body: Column(
        crossAxisAlignment: .start,
        children: [
          if (!widget.isFromForm)...[
          Row(
            children: [
              Expanded(
                child: TotalSavingsCoupon(
                  icon: AssetImages.totalSavings,
                  total: '₹450',
                  text: 'Total Savings',
                ),
              ),

              Expanded(
                child: TotalSavingsCoupon(
                  icon: AssetImages.totalCoupons,
                  total: '18',
                  text: 'Total Coupons',
                ),
              ),
            ],
          ),],

          SizedBox(height: 10,),
          AppText(text: widget.isFromForm ? 'Available Coupons' : 'All Coupons',fontWeight: FontWeight.w500,fontSize: 16,),

          SizedBox(height: 10,),

          ListView.separated(
              shrinkWrap: true,
              itemCount: coupons.length,
              itemBuilder: (context,index){
                return  CouponsWidgets(
                  onTap: (){
                    setState(() {
                      selectedIndex = index;
                    });
                    AppRoutes.pushNamed(AppRoutes.couponDetailsScreen,  arguments:  widget.isFromForm);
                  },
                  data: coupons[index],
                  isFromForm: widget.isFromForm,
                );

              },

            separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 10,);
            },
          ),



        ],
      ).pad(),



    );
  }
}