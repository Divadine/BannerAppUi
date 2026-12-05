import 'package:banner_app/features/order_form/view/fourthform/fourth_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fourth_form_notifier.dart';

final fourthFormProvider =NotifierProvider<FourthFormNotifier, List<FourthFormState>>(FourthFormNotifier.new);
