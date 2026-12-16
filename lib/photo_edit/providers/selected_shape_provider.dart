import 'package:flutter_riverpod/flutter_riverpod.dart';


final selectedShapeProvider = NotifierProvider<SelectedShapeNotifier,String?>(SelectedShapeNotifier.new);


class SelectedShapeNotifier  extends Notifier<String?>{

  @override
  String? build(){
    return null;
  }

  void selectShape(String? id){
    state = id;
  }


}