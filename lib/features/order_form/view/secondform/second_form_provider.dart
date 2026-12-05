import 'package:banner_app/features/order_form/view/secondform/second_form_notifier.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final secondFormProvider = NotifierProvider<SecondFormNotifier, SecondFormState>(SecondFormNotifier.new);