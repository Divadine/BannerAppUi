import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_notifier.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final firstFormProvider = NotifierProvider<FirstFormNotifier,FirstFormState>(FirstFormNotifier.new);


final selectedBannerProvider = StateProvider<BannerModel?>((ref) => null);