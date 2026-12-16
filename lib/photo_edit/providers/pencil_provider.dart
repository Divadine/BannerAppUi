
import 'dart:ui';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/enums/pencil_type.dart';
import 'package:banner_app/photo_edit/models/pencil_stroke_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class PencilState {
  final List<PencilStrokeModel> strokes;
  final List<PencilStrokeModel> redoStrokes;
  final PencilStrokeModel? currentStroke;
  final PencilType type;
  final Color color;

  const PencilState({
     this.strokes = const [],
     this.redoStrokes = const [],
    this.currentStroke,
     this.type = PencilType.pen,
     this.color = AppColors.button,
  });

  PencilState copyWith({
    List<PencilStrokeModel>? strokes,
    List<PencilStrokeModel>? redoStrokes,
    PencilStrokeModel? currentStroke,
    bool clearCurrent = false,
    PencilType? type,
    Color? color,

}){
    return PencilState(
      strokes: strokes ?? this.strokes,
      redoStrokes: redoStrokes ?? this.redoStrokes,
      currentStroke: clearCurrent ? null : (currentStroke ?? this.currentStroke),
      type: type ?? this.type,
      color: color ?? this.color,
    );
  }

  bool canUndo() {
    return strokes.isNotEmpty;
  }
  bool canRedo() {
    return redoStrokes.isNotEmpty;
  }
}


final pencilProvider = NotifierProvider<PencilNotifier, PencilState>(PencilNotifier.new);

class PencilNotifier extends Notifier<PencilState> {

  @override
  PencilState build() {
    return const PencilState();
  }


  double _widthFor(PencilType type){

    switch(type) {

      case PencilType.pen:
        return 3;

      case PencilType.marker:
        return 8.0;

      case PencilType.highlight:
        return 14;

      case PencilType.eraser:
        return 20;

    }
  }


  void pencilType(PencilType type){
    state = state.copyWith(type: type );
  }

  void pencilColor(Color color){
    state = state.copyWith(color: color);
  }

  void startStroke(Offset p){
    state = state.copyWith(currentStroke: PencilStrokeModel(
      points: [p],
      type: state.type,
      color: state.color,
      strokeWidth: _widthFor(state.type),
    ));
  }

  void addStroke(Offset p){
    state = state.copyWith(currentStroke: state.currentStroke?.copyWith(points: [...state.currentStroke!.points,p]));
  }
  void endStroke(){
    if(state.currentStroke != null){
      state = state.copyWith(strokes: [...state.strokes , state.currentStroke!],redoStrokes: [],clearCurrent: true);
    }
  }

  void undoStroke(){
    if(!state.canUndo()) return;
    state = state.copyWith(strokes: state.strokes.sublist(0, state.strokes.length - 1),redoStrokes: [...state.redoStrokes, state.strokes.last]);
  }

  void redoStroke(){

    if (!state.canRedo()) return;
    state = state.copyWith(strokes: [...state.strokes,state.redoStrokes.last],redoStrokes: state.redoStrokes.sublist(0, state.redoStrokes.length - 1));
  }

  //void clear() => state = [] as PencilState;
  void clear() => state = const PencilState();

  void restore(dynamic s) => state = s;

}
