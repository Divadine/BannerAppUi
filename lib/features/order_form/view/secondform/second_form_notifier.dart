import 'package:banner_app/features/order_form/view/secondform/second_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecondFormNotifier  extends Notifier<SecondFormState>{

  @override
  SecondFormState build(){
    return SecondFormState();
  }


  void selectedPriority(String? value){
    state = state.copyWith(priority: value);
  }

  void selectedAdditionalFormats(List<String> values){
    state = state.copyWith(additionalFormats: values);
  }

  void selectedFileFormats(List<String> values){
    state = state.copyWith(fileFormats: values);
  }

  void selectedBannerSize(String? value){
    state = state.copyWith(bannerSize: value);
  }

  void selectedDeliveryTime(String? value){
    state = state.copyWith(deliveryTime: value);
  }

  bool validate() {
    state = state.copyWith(showErrors: true);
    return state.isValid;
  }



  
}