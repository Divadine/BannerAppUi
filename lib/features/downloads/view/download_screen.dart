import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/downloads/data/download_data.dart';
import 'package:banner_app/features/downloads/widgets/download_files_card.dart';
import 'package:banner_app/features/downloads/widgets/download_screen_card_widgets.dart';
import 'package:banner_app/features/downloads/widgets/expired_bottom_design.dart';
import 'package:banner_app/features/request/data/enum/request_status.dart';
import 'package:banner_app/features/request/data/requestdata/request_data.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DownloadScreen  extends ConsumerStatefulWidget{
  final RequestModal requestData;
  const DownloadScreen({super.key, required this.requestData, });


  @override
  ConsumerState<DownloadScreen> createState() => _DownloadScreenState();

}

class _DownloadScreenState extends ConsumerState<DownloadScreen> {

  static const int totalDays = 30;

  bool get isExpired =>  widget.requestData.status == RequestStatus.accessexpired;
  int get usedDays => isExpired ? totalDays : (widget.requestData.progress! * totalDays).round();
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Downloads',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
        actions: [
          Tooltip(
            message: 'You can download your files within 30 days of order completion. After 30 days, you can only view the files. Downloading will no longer be available.',
            triggerMode: TooltipTriggerMode.tap,
            showDuration: const Duration(seconds: 4),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),

            ),
            textStyle: const TextStyle(fontSize: 11, color: Colors.black87),
            child: AppIconWidget(assetPath: AssetImages.info).padRight(20),
          ),
        ],
      ),
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            DownloadScreenCardWidgets(
              requestData: widget.requestData,
              days: usedDays,
              totalDays: totalDays,
              isExpired: isExpired,
        
            ),
        
            Container(
              decoration: BoxDecoration(
                border: Border.all(color:AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(text: 'Available Files',fontSize: 14,fontWeight: FontWeight.w500,),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.chipColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: AppText(text: '${files.length} files',color: AppColors.button,fontWeight: FontWeight.w500,fontSize: 12, ),
                      )
                    ],
                  ).pad(),
                  
                  SizedBox(height: 10,),
        
        
                  ...files.map((e) => DownloadFilesCard(
                      downloadFile: e,
                      isExpired: isExpired,
                      onTap: (){
                        if(isExpired){
                          AppRoutes.pushNamed(AppRoutes.imageFilePreview,arguments: e);
                        }
                      }
                  ).pad()
            )
        
                ],
              ),
            ).pad(),
        
        
        


        
        
          ],
        ),

      ),
      bottomNavigationBar: SafeArea(
        child: isExpired ? ExpiredBottomDesign(onTap: (){},)  :
        AppButton(
          title: 'Download all Files',
          bgColor: AppColors.button,
          textColor: AppColors.white,
          radius: BorderRadius.circular(12),
          onTap: (){},
        ).pad(),
      )
    );
  }
}