import 'dart:io';
import 'dart:math';

import 'package:banner_app/features/order_form/view/thirdform/third_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ThirdFormNotifier  extends Notifier<ThirdFormState>{

  //for 10 mb ku mela iruka koodathu
  static const maxBytes = 10 * 1024 * 1024;

  @override
  ThirdFormState build(){
    return ThirdFormState();
  }


  Future<String?> pickImage() async{
    final picker = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picker == null) return null;

    final file = File(picker.path);
    if (await file.length() > maxBytes) {
      return 'Image size should be less than 10 MB';
    }

    state = state.copyWith(photo: file);
    return null;

  }

  void mainHeading(String v){
    state = state.copyWith(mainHeading: v);

  }
  void greetingMessage(String v){
    state = state.copyWith(greetingMessage: v);

  }
  void footerText(String v){
    state = state.copyWith(footerText: v);

  }
  void designInstruction(String v){
    state = state.copyWith(designInstruction: v);
  }

  void removePhoto(){
    state = state.copyWith(clearPhoto: true,refInstruction: '');
  }

  void refInstruction(String v){
    state = state.copyWith(refInstruction: v);

  }
  
}