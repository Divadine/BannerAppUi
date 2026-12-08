import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'delete_account_state.dart';

class DeleteAccountNotifier  extends Notifier<DeleteAccountState>{

  @override
  DeleteAccountState build(){
    return  DeleteAccountState();
  }


  void reasonSelected(String? reason){
    state = state.copyWith(reason: reason, clearReason: reason == null,);
  }

  void checkBox(bool? value){
    state = state.copyWith(checked: value ?? false);
  }

  void reset() {
    state =  DeleteAccountState();
  }

  Future<void> submit(String otherText) async {

    reset();
  }


}