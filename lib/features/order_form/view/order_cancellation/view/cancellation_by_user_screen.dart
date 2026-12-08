import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/card_widget.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CancellationByUserScreen  extends ConsumerStatefulWidget{
  const CancellationByUserScreen({super.key});


  @override
  ConsumerState<CancellationByUserScreen> createState() => _CancellationByUserScreenState();
}

class _CancellationByUserScreenState extends ConsumerState<CancellationByUserScreen> {
  final TextEditingController otherReasonController = TextEditingController();
  String? selectedReason;
  List<String> reasons = ['Changed my Mind','Ordered by mistake','Found another service','Incorrect information','Other'];
  @override
  Widget build(BuildContext context){
    final banner = ref.watch(selectedBannerProvider);
    final photo = ref.watch(customPhotoProvider);

    final second = ref.watch(secondFormProvider);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Cancellation Order',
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
          children: [
            CardWidget(
              imageUrl: banner?.imageUrl ?? '',
              localPath: photo,
              title: 'Baby Birthday', // title: photo != null ? 'Custom Banner' : (banner?.title ?? 'Banner'),
              orderId: 'ord-001',
              priority: second.priority,
              subTitle: 'birthday',
              imageHeight: 150,
            ).pad(),
        
        
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child:  Column(
                crossAxisAlignment: .start,
                children: [
                  AppText(text: 'Why do you want to cancel?',fontWeight: FontWeight.w500,fontSize: 14,),
        
        
                  ...reasons.map((reason) {
                    return RadioListTile<String>(
                      value: reason,
                      title: AppText(text: reason, fontSize: 14),
                      groupValue: selectedReason,
                      contentPadding: EdgeInsets.zero,
                      visualDensity: VisualDensity(vertical: -3),
                      onChanged: (value){
                        setState(() {
                          selectedReason = value;
        
                        });
                      },
        
                    );
                  }),
        
                  if(selectedReason == 'Other')...[
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        spacing: 10,
                        crossAxisAlignment: .start,
                        children: [
        
                          AppText(text: 'Describe Your Reason',fontSize: 15,fontWeight: FontWeight.w500,),
                          AppTextField(

                              hintText: 'enter reason',
                              textController: otherReasonController,
                              onChange: (v){},
                              onSubmit: (v){},
                          ),
                        ],
                      ).pad(),
                    )
                  ],
                  
                ],
              ),
            ).pad(),
            
            
            AppButton(
                title: 'Submit Cancellation request',
                onTap: (){},
              radius: BorderRadius.circular(12),
            ).pad(10),

            AppButton(
              title: 'Keep Order',
              onTap: (){},
              radius: BorderRadius.circular(12),
              bgColor: Colors.transparent,
              border: Border.all(color: AppColors.button),
              textColor: AppColors.button,
            ).pad(10)
          ],
        ),
      ),
    );
  }
}