import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/views/home_provider.dart';
import 'package:banner_app/features/home/widgets/banner_section.dart';
import 'package:banner_app/features/home/widgets/section%20header.dart';
import 'package:banner_app/features/upload/view/upload_module_controller.dart';
import 'package:banner_app/features/upload/widgets/cam_gal_upload.dart';
import 'package:banner_app/features/upload/widgets/fill_form_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UploadModuleScreen  extends ConsumerStatefulWidget{
  const UploadModuleScreen({super.key});


  @override
  ConsumerState<UploadModuleScreen> createState() => _UploadModuleScreenState();
}

class _UploadModuleScreenState extends ConsumerState<UploadModuleScreen> {

  late final UploadModuleController controller = UploadModuleController(ref, () => mounted);


  @override
  Widget build (BuildContext context){
    final state = ref.watch(homeProvider);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Order',
        titleColor: AppColors.white,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      
      body: Column(
        spacing: 10,
        crossAxisAlignment: .start,
        children: [
          SizedBox(height: 10,),
          AppText(text: 'How would you like to start?',fontSize: 16,fontWeight: FontWeight.w500,),
          AppText(text: 'Choose a method to create your banner.',fontWeight: FontWeight.w400,fontSize: 14,color: AppColors.greyText,),
          SizedBox(height: 15,),
          FillFormWidget(

              onTap: controller.onFillFormTap


          ),
          SizedBox(height: 10,),
          Row(
            spacing: 10,
            children: [
              Expanded(
                  child: CamGalUpload(
                    title: 'Take a Photo', subtitle: 'Use your camera',
                    icon:AppIconWidget(assetPath: AssetImages.cameraBanner) ,
                    onTap: () async{
                      final res = await controller.cameraPicker();
                      if(res !=null){
                        AppRoutes.pushNamed(AppRoutes.previewUploadScreen,arguments: res);
                      }
                    },
                  )
              ),
              Expanded(
                  child: CamGalUpload(
                    icon:AppIconWidget(assetPath: AssetImages.gallery) ,
                    title: 'Choose photo',
                    subtitle: 'From your gallery',
                    onTap: () async {

                        final res = await controller.galleyTap();
                        if(res != null){
                         AppRoutes.pushNamed(AppRoutes.previewUploadScreen,arguments: res);
                        }
                    },

                  )
              ),

            ],
          ),


          SizedBox(height: 15,),
          BannerSection(
            title: 'Upcoming Event Banner',
            items: state.upcoming,
            onSeeAll: (){},
            onItemTap: (v){},
          ),

         

        ],
      ).pad(),
    );
  }
}