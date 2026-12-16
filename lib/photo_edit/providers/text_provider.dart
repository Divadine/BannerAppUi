import 'dart:ui';

import 'package:banner_app/photo_edit/models/gradient_model.dart';
import 'package:banner_app/photo_edit/models/text_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final textProvider = NotifierProvider(TextProviderNotifier.new);
final selectedTextProvider = NotifierProvider(SelectedTextProviderNotifier.new);



class SelectedTextProviderNotifier  extends Notifier<String?>{
  @override
  String? build(){
    return null;
  }

  void selectedText(String? id){
    state = id;
  }
}


class TextProviderNotifier  extends Notifier<List<TextModel>>{

  @override
  List<TextModel> build(){
    return [];
  }
  static const double canvasW = 300;
  static const double canvasH = 600;

  void addText(String text){
    final layer = TextModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: text,
    );
    state = [...state, layer];
    ref.read(selectedTextProvider.notifier).selectedText(layer.id);
  }




  void update(String id, TextModel Function(TextModel) fn) {
    state = [for (final l in state) l.id == id ? fn(l) : l];
  }

  void editText(String id, String t){

    update(id, (l) => l.copyWith(text: t));

  }
  void clearText(String id){

    state = state.where((e) => e.id != id).toList();
    ref.read(selectedTextProvider.notifier).selectedText(null);
  }


  void rotateText(String id, Offset delta){

    update(id, (l) => l.copyWith(rotation: l.rotation + delta.dx * 0.02));
  }

  void reSizeText(String id, Offset delta){

    update(id, (l) {
      final size = (l.fontSize + (delta.dx + delta.dy) * 0.3).clamp(10.0, 100.0);
      return l.copyWith(fontSize: size);
    });
  }

  void moveText(String id, Offset delta){

    update(id, (l) {
      final nx = (l.offset.dx + delta.dx).clamp(0.0, canvasW - 40);
      final ny = (l.offset.dy + delta.dy).clamp(0.0, canvasH - 40);
      return l.copyWith(offset: Offset(nx, ny));
    });
  }

  void duplicateText (String id) {
    final originalText = state.firstWhere((e) => e.id == id);
    final copy = originalText.copyWith(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        text: originalText.text,
        offset: Offset(
          (originalText.offset.dx + 20).clamp(0.0, canvasW - 40),
          (originalText.offset.dy + 20).clamp(0.0, canvasH - 40),
        ),
        fontSize: originalText.fontSize,
        color: originalText.color,
        opacity: originalText.opacity,
        rotation: originalText.rotation,
      curveMode: originalText.curveMode,
      curveValue: originalText.curveValue,
    );
    state = [...state,copy];
    ref.read(selectedTextProvider.notifier).selectedText(copy.id);
    // ref.read(selectedTextProvider.notifier).state = copy.id;
  }


  void textOpacity(String id, double v){
    update(id, (o) => o.copyWith(opacity: v));
  }
  void changeColor(String id, Color color){
    update(id, (o) => o.copyWith(color: color));
  }

  void textGradient(String id, GradientModel gradient){

    update(id, (g) => g.copyWith(gradient: gradient,clearGradient: gradient == null));

  }

  void setPerspective(String id, {required bool horizontal, required double value}) {
    update(id, (l) => l.copyWith(
      prespectiveHeight: horizontal ? value : l.prespectiveHeight,
      prespectiveWidth: horizontal ? l.prespectiveWidth : value,
    ));
  }

  void setShadowColor(String id, Color? color) =>
      update(id, (t) => t.copyWith(shadowColor: color, clearShadow: color == null));


  void setStrokeColor(String id, Color? c){
    update(id, (t) => t.copyWith(strokeColor: c, clearStroke: c == null));
  }


  void setStrokeSize(String id, double s){
    update(id, (t) => t.copyWith(strokeSize: s));
  }


  void setCurveMode(String id, int mode) {
    update(id, (l) => l.copyWith(
      curveMode: mode,
      // circle has no negative side
      curveValue: mode == 1 ? l.curveValue.clamp(0.0, 100.0) : l.curveValue,
    ));
  }

  void setCurveValue(String id, double v) =>
      update(id, (l) => l.copyWith(curveValue: v));


  void setAlign(String id, int a, double boxW) {
    const margin = 10.0;
    update(id, (l) {
      final x = switch (a) {
        0 => margin,
        1 => (canvasW - boxW) / 2,
        _ => canvasW - boxW - margin,
      };
      return l.copyWith(align: a, offset: Offset(x, l.offset.dy));
    });
  }

  void clear() => state = [];

  void restore(dynamic s) => state = s;
}
