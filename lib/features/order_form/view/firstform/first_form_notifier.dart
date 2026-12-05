
import 'package:banner_app/features/order_form/view/firstform/first_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FirstFormNotifier  extends Notifier<FirstFormState>{

  @override
  FirstFormState build(){
    return FirstFormState();
  }

  void setName(String v){
    state = state.copyWith(name: v);
  }

  void setMobile(String v){
    state = state.copyWith(mobileNumber: v);
  }
  void setAlternateMobile(String v){
    state = state.copyWith(alternateMobileNumber: v);
  }
  void setEmail(String v){
    state = state.copyWith(email: v);
  }


}