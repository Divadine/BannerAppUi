
import 'package:banner_app/features/coupons/models/coupons_data_model.dart';
import 'package:banner_app/features/coupons/widgets/coupons_widgets.dart';
import 'package:flutter/cupertino.dart';

List<CouponsDataModel> coupons = [
  CouponsDataModel(
      onTap: () {  },
    text: 'WELCOME OFFER',
    offerText: ' 20% OFF',
    offerSaveText: 'Save up to ₹400',
    description: 'Get 20% off on your first banner order.',
    validTillText: 'Valid till: 30 Nov 2026',
    status: true,
  ),
  CouponsDataModel(
    onTap: () {  },
    text: 'Welcome Offer',
    offerText: ' 40% OFF',
    offerSaveText: 'Save up to ₹400',
    description: 'Get 20% off on your first banner order.',
    validTillText: 'Valid till: 30 Nov 2026',
    status: false,
  ),

];