import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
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

    OrderAction(label: 'Cancellation', icon: AssetImages.cancellation, onTap: (){},showDot: true),
    OrderAction(label: 'Message', icon: AssetImages.chatBanner, onTap: (){},showDot: true),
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
      backgroundColor: AppColors.white,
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
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            CardWidget(
              imageUrl: banner?.imageUrl ?? '',
              localPath: photo,
              title: 'Baby Birthday', // title: photo != null ? 'Custom Banner' : (banner?.title ?? 'Banner'),
              progress: 0.5,
              orderId: 'ord-001',
              priority: second.priority,
              subTitle: 'birthday',
              imageHeight: 150,
            ).pad(),
            
            

        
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

            AppText(text: 'Order Information',fontSize: 16,fontWeight: FontWeight.w600,).padLeft(12),

            OrderInfoSection(),

            AppButton(
                title: 'Waiting for preview',
                onTap: (){}
            ).pad()

          ],
        ),
      ),
    );
  }
}