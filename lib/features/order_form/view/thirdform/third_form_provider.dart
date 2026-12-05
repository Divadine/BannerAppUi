import 'package:banner_app/features/order_form/view/thirdform/third_form_notifier.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final thirdFormProvider = NotifierProvider<ThirdFormNotifier, ThirdFormState>(ThirdFormNotifier.new);