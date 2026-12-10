import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/widgets/card_widget.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/tickets/data/ticket_home_data.dart';
import 'package:banner_app/features/tickets/widgtes/no_ticket_card.dart';
import 'package:banner_app/features/tickets/widgtes/ticket_select_dialog.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TicketsHomeScreen  extends ConsumerStatefulWidget{
  const TicketsHomeScreen({super.key});


  @override
  ConsumerState<TicketsHomeScreen> createState() => _TicketHomeScreenState();

}

class _TicketHomeScreenState extends ConsumerState<TicketsHomeScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'My Tickets',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: buildContent(),

      floatingActionButton: FloatingActionButton.extended(
          onPressed: (){
            AppDialogue.showPopup(
              showCloseIcon: true,
                context: context,
                content: TicketSelectDialog(
                  onOrderTap: () {
                    AppRoutes.pushNamed(AppRoutes.userOrderedScreen);
                  },
                  onAppTap: () {
                    AppRoutes.pushNamed(AppRoutes.createAppTicketForm1);
                  },

                ),
            );
          },
        backgroundColor: AppColors.primaryButton,
           icon:  AppIconWidget(assetPath: AssetImages.floatingAdd,),
            label: AppText(text: 'Rise a Ticket',fontSize: 15,fontWeight: FontWeight.w400,color: AppColors.white,),
      ).padBottom(30),
    );
  }

  Widget buildContent(){
    if(banners.isEmpty) {
      return NoTicketCard();
    }
    else {
      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: banners.length,
        separatorBuilder: (context, index) =>
        const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final d = banners[index];

          return CardWidget(
            imageUrl: d.imageUrl,
            title: d.title,
            orderId: d.id,
            priority: d.isPremium ? 'Premium' : 'Normal',
            subTitle: d.subCategory,
            issue: d.issue,
            onTap:(){
              AppRoutes.pushNamed(AppRoutes.ticketDetailsScreen,arguments: d.id);
            },
          );
        },
      );
    }
  }
}