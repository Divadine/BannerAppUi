import 'package:banner_app/features/order_form/view/price_summary/models/price_item.dart';

class PriceSummaryState {
  final List<PriceItem> item;
  final String? couponCode;
  final int discountPercent;

  const PriceSummaryState({
    this.item = const [], this.couponCode, this.discountPercent = 0,
  });
  int get subTotal => item.fold(0, (s, e) => s + e.amount);
  int get discount =>  couponCode == null ? 0 : (subTotal * discountPercent / 100).round();
  int get total => subTotal - discount;
  bool get hasCoupon => couponCode != null;

  PriceSummaryState copyWith({
    List<PriceItem>? item,
    String? couponCode,
    int? discountPercent,
    bool clearCoupon = false,
}) {
    return PriceSummaryState(
      item: item ?? this.item,
      couponCode: clearCoupon ? null : (couponCode ?? this.couponCode),
      discountPercent: clearCoupon ? 0 : (discountPercent ?? this.discountPercent),

    );
  }
}