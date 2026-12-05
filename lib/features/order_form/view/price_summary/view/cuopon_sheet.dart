import 'dart:ui';

import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CouponSheet extends ConsumerStatefulWidget {
  const CouponSheet({super.key});
  @override
  ConsumerState<CouponSheet> createState() => _CouponSheetState();
}

class _CouponSheetState extends ConsumerState<CouponSheet> {
  final controller = TextEditingController();
  String? error;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> apply() async {
    final err = await ref.read(priceSummaryProvider.notifier).applyCoupon(controller.text);
    if (!mounted) return;
    if(err.isEmpty) {
      AppRoutes.pop();
    }

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        AppText(text: 'Apply Coupon', fontSize: 16, fontWeight: FontWeight.w600),
        AppTextField(
          hintText: 'Enter coupon code',
          textController: controller,
          onChange: (_) => setState(() => error = null),
          onSubmit: (_) => apply(),
        ),
        if (error != null)
          AppText(text: error!, color: AppColors.redBorder, fontSize: 12),
        AppButton(title: 'Apply', bgColor: AppColors.button, onTap: apply),
      ],
    );
  }
}