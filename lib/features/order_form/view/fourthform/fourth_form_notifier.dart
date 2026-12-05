import 'dart:io';

import 'package:banner_app/features/order_form/view/fourthform/fourth_form_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class FourthFormNotifier  extends Notifier <List<FourthFormState>>{
  static const maxBytes = 10 * 1024 * 1024;

  String _newId() => DateTime.now().microsecondsSinceEpoch.toString();
  @override
  List<FourthFormState> build(){

    return [FourthFormState(id:_newId())];
  }

  void add(){
    state = [FourthFormState(id: _newId()), ...state,];

  }

  void remove(String id){
    state = state.where((e) => e.id != id).toList();
  }

  void update(String id, FourthFormState Function(FourthFormState) fn){
    state = [for (final e in state) e.id == id ? fn(e) : e];
  }

  void setName(String id, String v) => update(id, (e) => e.copyWith(name: v));
  void setSubName(String id, String v) => update(id, (e) => e.copyWith(subName: v));
  void setDescription(String id, String v) => update(id, (e) => e.copyWith(description: v));
  void removePhoto(String id) => update(id, (e) => e.copyWith(clearPhoto: true));

  Future<String?> pickImage(String id) async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return null;

    final file = File(picked.path);
    if (await file.length() > maxBytes) {
      return 'Image size should be less than 10 MB';
    }
    update(id, (e) => e.copyWith(photo: file));
    return null;
  }

  bool get isValid => state.isNotEmpty && state.every((e) => e.isValid);
  bool get hasValidEntry => state.any((e) => e.isValid);
  List<FourthFormState> get validEntries =>state.where((e) => e.isValid).toList();


}