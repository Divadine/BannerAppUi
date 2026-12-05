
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
import 'package:banner_app/features/order_form/view/advance_payment/enum/pay_option.dart';
import 'package:banner_app/features/order_form/view/advance_payment/widget/radio_tile.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/data_rows.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/priority_chip.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/sections_container.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_provider.dart';
import 'package:banner_app/features/order_form/view/price_summary/widgets/price_row_label_amount.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'advance_payement_notifier.dart';
import 'advance_payment_state.dart';

class AdvancePaymentScreen  extends ConsumerWidget{
  const AdvancePaymentScreen({super.key});

  int _payable(int total, PayOption o) =>
      o == PayOption.advance ? (total / 2).round() : total;

  @override
  Widget build(BuildContext context, WidgetRef ref){
    final banner = ref.watch(selectedBannerProvider);
    final second = ref.watch(secondFormProvider);
    final total = ref.watch(priceSummaryProvider).total;
    final option = ref.watch(paymentOptionProvider);
    final photo = ref.watch(customPhotoProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Advance Payment',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
        
            SizedBox(height: 10,),
            if (photo != null || banner != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    photo != null
                        ? Image.file(
                      File(photo),
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                        : AppCachedNetworkImage(
                      imageUrl: banner!.imageUrl,
                      height: 200,
                      width: double.infinity,
                    ),
                    Positioned(
                      right: 10,
                      top: 6,
                      child: GestureDetector(
                        onTap: () {},
                        child: AppIconWidget(assetPath: AssetImages.maxImage),
                      ),
                    ),
                  ],
                ),
              ),
            SectionsContainer(
                title: '',
                children: [
                  DataRows(label: 'Order Id', labelValues: 'ORD-001',),
                  DataRows(label: 'Banner', labelValues: banner?.title ?? '',), //labelValues: photo != null ? 'Custom Banner' : (banner?.title ?? ''),
                  DataRows(label: 'Delivery Priority', valueWidget: PriorityChip(priority: second.priority ?? ''),),
                  DataRows(label: 'Estimated Delivery Time', labelValues: second.deliveryTime ?? ''),
                ]
            ),
        
            SizedBox(height: 20,),
            SectionsContainer(
                title: 'Payment Summary',
                children: [
                  PriceRow(label: 'Toatal Amount', value: '₹$total', bold: true),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(text: 'Advance amount',fontWeight: FontWeight.w600,fontSize: 14,),
                      SizedBox(height: 20,),
                      RadioTile(
                        label: '₹ ${_payable(total, PayOption.advance)} (50%)',
                        selected: option == PayOption.advance,
                        onTap: () => {}
        
                      ),
                      SizedBox(height: 20,),
                      RadioTile(
                        label: 'Full payment - ₹ $total',
                        selected: option == PayOption.full,
                        onTap: () =>{}
        
                      ),
                      const SizedBox(height: 4),
                    ],
                  ).pad()
                ]
            ),
            SizedBox(height: 20,),
            AppButton(
                title: 'Proceed to pay',
                onTap: (){

                  final banner = ref.read(selectedBannerProvider);
                  final second = ref.read(secondFormProvider);
                  final total = ref.read(priceSummaryProvider).total;
                  final option = ref.read(paymentOptionProvider);
                  final paid = option == PayOption.advance ? (total / 2).round() : total;

                  ref.read(orderResultProvider.notifier).set(
                    AdvancePaymentResultState(
                      orderId: 'ORD-001',
                      bannerTitle: banner?.title ?? '',
                      deliveryPriority: second.priority ?? '',
                      deliveryTime: second.deliveryTime ?? '',
                      total: total,
                      paid: paid,
                      status: option == PayOption.full ? 'Fully paid' : 'Advance paid',
                    ),
                  );

                  AppRoutes.pushNamed(AppRoutes.orderSuccessScreen);
                },
              radius: BorderRadiusGeometry.circular(12),
            ).pad()
        
        
        
          ],
        ).pad(),
      ),
    );
  }
}