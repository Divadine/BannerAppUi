import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/sections_container.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/cuopon_sheet.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_provider.dart';
import 'package:banner_app/features/order_form/view/price_summary/widgets/coupon_card.dart';
import 'package:banner_app/features/order_form/view/price_summary/widgets/price_row_label_amount.dart';
import 'package:banner_app/features/upload/view/custom_phot_notifier.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PriceSummaryScreen extends ConsumerWidget {
  const PriceSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banner = ref.watch(selectedBannerProvider);
    final price = ref.watch(priceSummaryProvider);
    final photo = ref.watch(customPhotoProvider);



    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Price Summary',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Column(
                spacing: 15,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (photo != null || banner != null)
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: photo != null
                              ? Image.file(
                            File(photo),
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                              : AppCachedNetworkImage(
                            imageUrl: banner!.imageUrl,
                            height: 180,
                            width: double.infinity,
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: AppIconWidget(assetPath: AssetImages.maxImage),
                        ),
                      ],
                    ),

                  CouponCard(
                    code: price.couponCode,
                    onRemove: () {  },
                    onTap: () => AppUiHelper.showBottomSheet(context: context, child: CouponSheet(
                    )),

                  ),

                  SectionsContainer(
                    title: 'Price Summary',
                    children: [
                      for (final i in price.item)
                        PriceRow(label: i.label, value: '₹${i.amount}'),
                      if (price.hasCoupon) ...[
                        const Divider(height: 1),
                        PriceRow(label: 'Sub Total', value: '₹${price.subTotal}'),
                        PriceRow(
                          label: 'Coupon Discount (${price.discountPercent}%)',
                          value: '-₹${price.discount}',
                          valueColor: AppColors.greenColor,
                        ),
                      ],
                      PriceRow(label: 'Total', value: '₹${price.total}', bold: true),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AppButton(
            title: 'Continue',
            bgColor: AppColors.button,
            radius: BorderRadius.circular(12),
            onTap: () => {AppRoutes.pushNamed(AppRoutes.advancePaymentScreen),} //
          ).pad(15),
        ],
      ),
    );
  }
}