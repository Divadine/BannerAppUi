
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/features/preference_choose/views/preference_notifier.dart';
import 'package:banner_app/features/preference_choose/views/preference_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PreferenceControllers {

  PreferenceControllers(this.ref, this.isMounted);
  final WidgetRef ref;
  final bool Function() isMounted;

   PreferenceNotifier get notifier => ref.read(preferenceProvider.notifier);

  void onSelect(String id){
    notifier.toggleList(id);
  }

  Future<void> onContinue() async {
    final context = ref.context;
    final error =  await notifier.submit();
    if (!context.mounted) return;
    if(error != null){
      AppSnackBar.show(context:ref.context , message: error);
    }else{
      AppRoutes.pushNamed(AppRoutes.homeScreen);

    }

  }

  void onSkip(){
    AppRoutes.pushNamed(AppRoutes.homeScreen);
  }

}