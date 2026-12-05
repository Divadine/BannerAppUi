import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/advance_payment/view/advance_payment_state.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/data_rows.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/priority_chip.dart';
import 'package:banner_app/features/order_form/view/price_summary/widgets/price_row_label_amount.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrderSuccessScreen extends ConsumerWidget {
  const OrderSuccessScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(orderResultProvider);
    if (r == null) return const Scaffold(body: SizedBox());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.loginGr1, AppColors.loginGr2],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              spacing: 12,
              children: [
                const SizedBox(height: 20),
                AppIconWidget(assetPath: AssetImages.success,),

                AppText(
                  text: 'Order Placed Successfully!',
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
                AppText(
                  text: 'Your order is confirmed and your advance payment was successful.',
                  color: AppColors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                AppText(
                  text: '₹${r.paid}',
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                ),
                AppText(
                  text: 'Advance Payment Successful',
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(text: 'Order Details', fontWeight: FontWeight.w600).pad(),
                      DataRows(label: 'Order ID', labelValues: r.orderId),
                      DataRows(label: 'Banner', labelValues: r.bannerTitle),
                      DataRows(
                        label: 'Delivery Priority',
                        valueWidget: PriorityChip(priority: r.deliveryPriority),
                      ),
                      DataRows(label: 'Estimated Delivery', labelValues: r.deliveryTime),
                      const Divider(height: 1),
                      AppText(text: 'Payment Summary', fontWeight: FontWeight.w600).pad(),
                      PriceRow(label: 'Total Amount', value: '₹${r.total}', bold: true),
                      PriceRow(
                        label: 'Advance paid',
                        value: '₹${r.paid}',
                        valueColor: Colors.green,
                      ),
                      PriceRow(label: 'Remaining Balance', value: '₹${r.balance}', bold: true),
                      DataRows(label: 'Payment Method', labelValues: r.method),
                      DataRows(
                        label: 'Payment Status',
                        valueWidget: AppText(
                          text: r.status,
                          color: Colors.green,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ).padVertical(12),

                const SizedBox(height: 8),
                AppButton(
                  title: 'View Details',
                  bgColor: AppColors.white,
                  textColor: AppColors.button,
                  radius: BorderRadius.circular(8),
                  onTap: () {
                    AppRoutes.pushNamed(AppRoutes.viewDetailsScreen,);
                  },
                ),
                AppButton(
                  title: 'Back to home',
                  bgColor: Colors.white.withAlpha(30),
                  border: Border.all(color: AppColors.white),
                  textColor: AppColors.white,
                  radius: BorderRadius.circular(8),
                  onTap: () {

                    AppRoutes.pushNamed(AppRoutes.mainScreen);

                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}