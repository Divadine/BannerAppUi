import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_notifier.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final priceSummaryProvider = NotifierProvider<PriceSummaryNotifier, PriceSummaryState>(PriceSummaryNotifier.new);