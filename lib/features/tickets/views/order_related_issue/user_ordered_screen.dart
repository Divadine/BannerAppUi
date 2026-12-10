import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/request/widgets/request_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserOrderedScreen  extends ConsumerStatefulWidget{
  const UserOrderedScreen({super.key});


  @override
  ConsumerState<UserOrderedScreen> createState() => _UserOrderedScreenState();
}

class _UserOrderedScreenState extends ConsumerState<UserOrderedScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Order Related Tickets',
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
        children: [

          Expanded(
              child: RequestWidget(
                isDownload: false,
                isTicket: true,
                onTicketTap: (request){
                  AppRoutes.pushNamed(AppRoutes.createOrderTicketForm1,arguments: request);
                },
              ),
          )
        ],
      ),
    );
  }
}