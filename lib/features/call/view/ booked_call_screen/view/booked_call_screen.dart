import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/call/data/cal_data.dart';
import 'package:banner_app/features/call/widgets/scheduled_card.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/card_widget.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookedCallScreen  extends ConsumerStatefulWidget{
  const BookedCallScreen({super.key});


  @override
  ConsumerState<BookedCallScreen> createState() => _BookedCallScreenState();
}

class _BookedCallScreenState extends ConsumerState<BookedCallScreen> {

  late bool isExpanded = false;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Call booked ',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          //spacing: 10,
          children: [
            CardWidget(
              isCallBooked: true,
              imageUrl:
              'https://t4.ftcdn.net/jpg/14/20/54/31/360_F_1420543122_T4vc8SV5SWOVWezutNONnlBqH4Yz7Qa1.jpg',
              title: 'Baby Birthday',
              orderId: 'ord-001',
              subTitle: 'birthday',
              imageHeight: 150,
            ).pad(),
        
        
            AppButton(
                title: 'Add Request',
                onTap: (){},
              radius: BorderRadius.circular(12),
              prefixIcon: AssetImages.add,
            ).pad(),

            AppText(text: 'Current Schedule',fontSize: 16,fontWeight: FontWeight.w500,).padLeft(),

            ScheduleCard(data: current).pad(),

            AppText(text: 'Previous Schedule',fontSize: 16,fontWeight: FontWeight.w500,).padLeft(),

            ...previous.map((s) => ScheduleCard(data: s).pad()),

          ],
        ),
      ),
    );
  }
}