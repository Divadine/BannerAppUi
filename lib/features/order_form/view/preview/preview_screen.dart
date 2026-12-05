import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_provider.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/data_rows.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/image_preview.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/person_preview.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/priority_chip.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/sections_container.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/file_chip.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PreviewScreen extends ConsumerStatefulWidget {

  const PreviewScreen({super.key,  });

  @override
  ConsumerState<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends ConsumerState<PreviewScreen> {

  bool agreed = false;
  @override
  Widget build(BuildContext context){
    final banner = ref.watch(selectedBannerProvider);
    final firstForm = ref.watch(firstFormProvider);
    final secondForm = ref.watch(secondFormProvider);
    final thirdForm = ref.watch(thirdFormProvider);
    final fourthForm = ref.watch(fourthFormProvider);
    final photo = ref.watch(customPhotoProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Order',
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
          spacing: 10,
          children: [
            Stack(
              children:[
                ClipRRect(
                  child:  photo != null  ? Image.file( File(photo), height: 200, width: double.infinity,  fit: BoxFit.cover, ) :
                     banner != null ?
                  AppCachedNetworkImage(
                    imageUrl: banner!.imageUrl,
                    height: 200,
                    width: double.infinity,
                  )  : const SizedBox.shrink(),
                ),

                if (photo != null || banner != null)
                Positioned(
                  top: 6,right: 10,
                    child: GestureDetector(
                      onTap: (){},
                        child: AppIconWidget(assetPath: AssetImages.maxImage,)
                    ),
                ),

              ] 
            ),
            SectionsContainer(
              title: 'Personal Details',
              children: [
                DataRows(label: 'Name', labelValues: firstForm.name,),
                DataRows(label: 'Mobile Number', labelValues: firstForm.mobileNumber,),
                DataRows(label: 'Alternate Mobile Number', labelValues: firstForm.alternateMobileNumber,),
                DataRows(label: 'Email', labelValues: firstForm.email,),
              ],
            ),
        
        
            SectionsContainer(
                title: 'Banner Information', 
                children: [
                  DataRows(label: 'Delivery Priority', labelValues: secondForm.priority ?? '',valueWidget: PriorityChip(priority: secondForm.priority ?? ''),),
                  DataRows(label: 'Format ', labelValues: secondForm.additionalFormats.join(', '),),
                  DataRows(label: 'File Format ', labelValues: secondForm.fileFormats.join(', '),),
                  DataRows(label: 'Banner Size ', labelValues: secondForm.bannerSize ?? '',),
                  DataRows(label: 'Delivery Time ', labelValues: secondForm.deliveryTime ?? '',),
        
        
                ]
            ),
        
            SectionsContainer(
                title: 'Banner Content',
                children: [

                  DataRows(stacked: true ,label:'Main Heading', labelValues: thirdForm.mainHeading!, ),
                  const Divider(),
                  DataRows(stacked: true ,label:'Greeting Line', labelValues: thirdForm.greetingMessage!, ),
                  const Divider(),
                  DataRows(stacked: true ,label:'Footer text', labelValues: thirdForm.footerText!, ),
                  const Divider(),
                  DataRows(stacked: true ,label:'Design Instruction', labelValues: thirdForm.designInstruction!, ),
                  const Divider(),
                  if (thirdForm.photo != null)
                    DataRows(
                      stacked: true ,
                      label: 'Reference',
                      valueWidget:thirdForm.photo == null? null :  FileChip(file: thirdForm.photo!,showEye: true,onTap:() =>  showImagePreview(context, thirdForm.photo!),),
                    ),
                  if(thirdForm.refInstruction != null)
                    DataRows(stacked: true, label:'Reference Instruction', labelValues: thirdForm.refInstruction!, ),
        
                ]
            ),
        

            SectionsContainer(
                title: 'Banner Photos',
                boxed: false,
                children: [
                  for(final p in fourthForm)
                    PersonPreview(entry: p)
                ]
            ),
            SizedBox(height: 10,),
            Column(
              spacing: 10,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          agreed = !agreed;
                        });
                      },
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          //borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                        ),
                        child: agreed ? AppIconWidget(assetPath: AssetImages.tick,color: Colors.green,) : null ,
                      ),
                    ),

                    SizedBox(width: 10,),
                     Expanded(
                      child: AppText( text : 'I agree to the Terms & Conditions and Privacy Policy.'),
                    ),
                  ],
                ).padLeft(),
                SizedBox(height: 10,),
                AppButton(
                  title: 'Order Now',
                  bgColor: agreed ? AppColors.button : AppColors.button.withAlpha(300),
                  onTap: () {

                    AppRoutes.pushNamed(AppRoutes.priceSummaryScreen);
                  },
                ),
              ],
            ),
          ],
        
        ).pad(),
      ),
    );
  }
}