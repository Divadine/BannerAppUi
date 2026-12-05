
import 'package:banner_app/features/preference_choose/views/preference_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PreferenceNotifier  extends Notifier<PreferenceState>{

  @override
  PreferenceState build(){
    return PreferenceState();
  }

  void toggleList(String id){
    final updated = {...state.selectedIds};
    if(updated.contains(id)){
      updated.remove(id);
    }else{
      updated.add(id);
    }

    state = state.copyWith(selectedIds: updated);
  }

  Future<String?> submit() async {
    if(state.selectedIds.isEmpty){
      return 'select one preference';
    }

    return null;
  }
}