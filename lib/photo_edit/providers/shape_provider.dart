


import 'dart:math';
import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:banner_app/photo_edit/models/shape_layers.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final shapeProvider = NotifierProvider<ShapeProvider,List<ShapeLayers>>(ShapeProvider.new);
class ShapeProvider  extends Notifier<List<ShapeLayers>>{

  @override
  List<ShapeLayers> build(){
    return [];
  }

  static const double canvasW = 300;
  static const double canvasH = 600;


  Size _bounds(ShapeLayers s) {
    final c = cos(s.rotation).abs(),
        n = sin(s.rotation).abs();
    return Size(s.width * c + s.height * n, s.width * n + s.height * c);
  }


  bool _fits(ShapeLayers s) {
    final b = _bounds(s);
    return b.width <= canvasW && b.height <= canvasH;
  }


  ShapeLayers _clamp(ShapeLayers s) {
    final b = _bounds(s);
    final cx = (s.left + s.width / 2).clamp(b.width / 2, canvasW - b.width / 2);
    final cy = (s.top + s.height / 2).clamp(b.height / 2, canvasH - b.height / 2);
    return s.copyWith(left: cx - s.width / 2, top: cy - s.height / 2);
  }


  void addShape(ShapeType shapeType){
    final id =DateTime.now().microsecondsSinceEpoch.toString();
    final layer = ShapeLayers(id: id, type: shapeType);
    state = [...state, layer ];
    ref.read(selectedShapeProvider.notifier).selectShape(id);
  }

  void deleteShape(String id){
    state = state.where((e) => e.id != id).toList();
    if(ref.read(selectedShapeProvider) == id){
      ref.read(selectedShapeProvider.notifier).selectShape(id);
    }
  }

  void rotateShape(String id, double angle){
    state = state.map((e) {
      if(e.id == id){
        final n = e.copyWith(rotation: angle);
        return _fits(n) ? _clamp(n) : e;
      }
      return e;
    }).toList();
  }

  void reSizeShape(String id, double width, double height) {
    state = state.map((s) {
      if(s.id == id){
        final n = s.copyWith(width: width, height: height);
        return _fits(n) ? _clamp(n) : s;
      }
      return s;
    }).toList();

  }

  void moveShape(String id, double left, double top){
    state = state.map((shape) {
      if (shape.id == id) {
        return _clamp(shape.copyWith(left: left, top: top));
      }
      return shape;
    }).toList();
  }

  void undoShape(){
    if(state.isEmpty) return;
    state = state.sublist(0, state.length - 1);
  }

  void redoShape(){
    if(state.isEmpty) return;
    state = [...state, state.last];
  }


  void clear() => state = [];

  void restore(dynamic s) => state = s;
}