
import 'package:banner_app/features/profile/rate_us/view/rate_us_notifier.dart';
import 'package:banner_app/features/profile/rate_us/view/rate_us_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final rateUsProvider = NotifierProvider<RateUsNotifier, RateUsState>(RateUsNotifier.new);