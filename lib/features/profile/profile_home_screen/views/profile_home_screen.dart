import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_container.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/profile/profile_home_screen/widgets/my_activities_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileHomeScreen  extends ConsumerStatefulWidget{
  const ProfileHomeScreen({super.key});


  @override
  ConsumerState<ProfileHomeScreen> createState() => _ProfileHomeScreenState();

}

class _ProfileHomeScreenState extends ConsumerState<ProfileHomeScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Profile',
        titleColor: AppColors.white,

        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(

        children: [

          SizedBox(height: 20,),
          Container(
           decoration: BoxDecoration(
             color: AppColors.white,
             borderRadius: BorderRadius.circular(10),
             border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
           ),
              child: Row(
                spacing: 20,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: AppCachedNetworkImage(
                        width: 100,height: 80,
                        fit: BoxFit.cover,
                          imageUrl:
                         'https://static.vecteezy.com/system/resources/thumbnails/026/946/515/small/futuristic-sports-car-ai-generative-photo.jpg',
                      )
                  ),
                  Column(
                    spacing: 10,
                    crossAxisAlignment: .start,
                    children: [
                      AppText(text: 'DineshKumar',fontWeight: FontWeight.w500,fontSize: 14,),

                      AppText(text: '9876543210',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,),

                      AppButton(
                        height: 25,
                          width: 120,
                          title: 'Edit Profile',
                          onTap: (){}
                      )
                    ],
                  )
                ],
              ).pad(10)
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
              spacing: 10,
              children: [
                AppText(text: 'My Dashboard',fontWeight: FontWeight.w500,fontSize: 16,),


                Container(
                  height: 60,
                  decoration: BoxDecoration(
                      color: AppColors.chipColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            AppText(text: '12',color: AppColors.button,),
                            AppText(text: 'Total Orders',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,)
                          ],
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 30,
                        color: AppColors.textFieldBorder,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            AppText(text: '06',color: Colors.deepOrange,),
                            AppText(text: 'Pending',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,)
                          ],
                        ),
                      ),
                      Container(
                        width: 2,
                        height: 30,
                        color: AppColors.textFieldBorder,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            AppText(text: '06',color: AppColors.greenColor,),
                            AppText(text: 'Completed',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,)
                          ],
                        ),
                      ),

                    ],
                  ),
                )
              ],
            ).pad(),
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
                AppText(text: 'My Activities',fontSize: 16,fontWeight: FontWeight.w500,),

                MyActivitiesWidget(
                  icon: AssetImages.mytickets,
                  title: 'My Tickets',
                  subtitle: 'View your suport tickets',
                  onTap: () {  },
                  trailingIcon: AssetImages.forwardIcon,
                ),
                MyActivitiesWidget(
                  icon: AssetImages.mycoupons,
                  title: 'My Coupons',
                  subtitle: 'Available and used coupons',
                  onTap: () {  },
                  trailingIcon: AssetImages.forwardIcon,
                ),
                MyActivitiesWidget(
                  icon: AssetImages.mydrafts,
                  title: 'My Drafts',
                  subtitle: 'Continue your designs',
                  onTap: () {  },
                  trailingIcon: AssetImages.forwardIcon,
                ),
                MyActivitiesWidget(
                  icon: AssetImages.savedbanner,
                  title: 'Saved Banners',
                  subtitle: 'Your saved banner designs',
                  onTap: () {  },
                  trailingIcon: AssetImages.forwardIcon,
                ),
              ],
            ).pad(),
          )



        ],
      ).pad(),
    );
  }
}