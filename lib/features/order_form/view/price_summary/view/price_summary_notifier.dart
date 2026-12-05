
import 'package:banner_app/features/order_form/view/firstform/first_form_provider.dart';
import 'package:banner_app/features/order_form/view/price_summary/models/price_item.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_state.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PriceSummaryNotifier  extends Notifier<PriceSummaryState>{

  @override
  PriceSummaryState build() {
    final banner = ref.read(selectedBannerProvider);
    final second = ref.read(secondFormProvider);

    return PriceSummaryState(item: [
      PriceItem(label:  'Template price', amount: banner?.price ?? 0, ),
      for (final f in second.additionalFormats) PriceItem(label: f, amount: BannerPrices.format(f)),
      if (second.bannerSize != null)
        PriceItem(label: 'Banner Size', amount: BannerPrices.size(second.bannerSize!),),
      if (second.priority != null)
        PriceItem(label: 'Priority Cost',amount:  BannerPrices.priority(second.priority!)),
    ]);
  }



  Future<String> applyCoupon(String couponCode) async {
    final c = couponCode.trim().toUpperCase();

    if(c.isEmpty) return 'Coupon code cannot be empty';

    state = state.copyWith(couponCode: couponCode,discountPercent: 20);
    return '';

  }

  void removeCoupon(){
    state = state.copyWith(clearCoupon: true);
  }

}