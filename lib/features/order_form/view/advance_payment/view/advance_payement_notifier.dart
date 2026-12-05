
import 'package:banner_app/features/order_form/view/advance_payment/enum/pay_option.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdvancePaymentNotifier  extends Notifier<PayOption>{

  @override
  PayOption build(){
    return PayOption.advance;
  }

  void selectOption(PayOption option){
    state = option;
  }
}

final paymentOptionProvider = NotifierProvider<AdvancePaymentNotifier, PayOption>(AdvancePaymentNotifier.new);