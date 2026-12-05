
import 'dart:io';

import 'package:banner_app/features/upload/data/enum/enum_method.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UploadModuleNotifier  extends Notifier<UploadMethod>{

  @override
  UploadMethod build(){
    return UploadMethod.none;
  }


  void selectMethod(UploadMethod method){
    state = method;
  }
}





