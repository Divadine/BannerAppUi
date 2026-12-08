
import 'package:banner_app/features/profile/rate_us/view/rate_us_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RateUsNotifier  extends Notifier<RateUsState>{

  @override
  RateUsState build(){
    return  RateUsState();
  }

  void ratings(int value){
    state = state.copyWith(rating: state.rating == value ? value -1 : value);
  }

  void reason(String? value){
    state = state.copyWith(reason: value, clearReason: value == null,);
  }

  Future<void> submit(String feedback) async {

  }

}