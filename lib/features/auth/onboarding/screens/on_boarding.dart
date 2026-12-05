import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/features/auth/onboarding/models/onboard_model.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnBoardingScreen  extends ConsumerStatefulWidget{
  const OnBoardingScreen({super.key});


  @override
  ConsumerState<OnBoardingScreen> createState() => _OnBoardingState();

}

class _OnBoardingState extends ConsumerState<OnBoardingScreen> {

  PageController pageController = PageController();
  int currentPage = 0;


  List<OnBoardModel> onBoardList = [
    OnBoardModel(
        image: AssetImages.onBoard11,
        title: 'Discover Your Style',
        description: 'Find the perfect banner design for every special occasion.'
    ),
    OnBoardModel(
        image: AssetImages.onBoard22,
        title: 'Make It Personal',
        description: 'Add your photos and details to bring your banner to life.'
    ),
    OnBoardModel(
        image: AssetImages.onBoard33,
        title: 'From Order to Download',
        description: 'Find the perfect banner design for every special occasion.'
    ),
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
 Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.onBoardingBg,
      appBar: AppBar(toolbarHeight: 0, backgroundColor: AppColors.onBoardingBg,),
     body: SafeArea(
       child: Column(
         children: [
           Expanded(
             child: PageView.builder(
                 controller: pageController,
               itemCount: onBoardList.length,
                 onPageChanged: (value) {
                   setState(() {
                     currentPage = value;
                   });
                 },
                 itemBuilder: (context, index){
                 final model = onBoardList[index];
                 return Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   spacing: 20,
                   children: [
                     SizedBox(height: 10,),
                     SizedBox(
                       height: MediaQuery.sizeOf(context).height * 0.4,
                       child: AppIconWidget(
                         assetPath: model.image,
                         fit: BoxFit.contain,
                         size: MediaQuery.sizeOf(context).width,
                       ),
                     ),
                     const SizedBox(height: 50),
                     AppText(
                        text: model.title,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                   ),
                     AppText(
                         text: model.description,
                         fontSize: 16,
                         textAlign: TextAlign.center,
                       fontWeight: FontWeight.w400,
                       color: AppColors.onBoardDescription,
                     ),
                   ],
                 ).padHorizontal(40);
                 }
             ),
           ),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: List.generate(onBoardList.length, (dots){
               return Container(

                 margin: EdgeInsets.symmetric(horizontal: 5),
                 height: 8,
                 width: currentPage == dots ? 10: 10,
                 decoration: BoxDecoration(
                     shape: BoxShape.circle,
                   color:currentPage == dots ?  AppColors.primaryButton: AppColors.onBoardDots,
                   // borderRadius: BorderRadius.circular(30)
                 ),
               );
             })
           ),
           SizedBox(height: 15),
         ],
       ),
     ),

      bottomNavigationBar: SafeArea(
        child: AppButton(
          height: 46,
            radius: BorderRadius.circular(12),
            title: 'Get Started',
          fontSize: 16,
            onTap: (){
            setState(() {
              if(currentPage < onBoardList.length - 1){
                pageController.animateToPage(currentPage+1, duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
              }else{
                AppRoutes.pushAndRemoveUntil(AppRoutes.loginScreen);
              }
            });
            },

        ).pad(40),
      ),

    );
  }

}