import 'dart:math';
import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:banner_app/photo_edit/models/shape_layers.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final shapeProvider =
NotifierProvider<ShapeProvider, List<ShapeLayers>>(ShapeProvider.new);

class ShapeProvider extends Notifier<List<ShapeLayers>> {
  @override
  List<ShapeLayers> build() => [];

  static const double canvasW = 350;
  static const double canvasH = 500;

  Size _bounds(ShapeLayers s) {
    final c = cos(s.rotation).abs(), n = sin(s.rotation).abs();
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

  ShapeLayers? _find(String id) => state.where((s) => s.id == id).firstOrNull;

  void update(String id, ShapeLayers Function(ShapeLayers) fn) {
    state = [for (final s in state) s.id == id ? fn(s) : s];
  }

  void addShape(ShapeType shapeType) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    state = [...state, ShapeLayers(id: id, type: shapeType)];
    ref.read(selectedShapeProvider.notifier).selectShape(id);
  }

  void deleteShape(String id) {
    state = state.where((e) => e.id != id).toList();
    if (ref.read(selectedShapeProvider) == id) {
      ref.read(selectedShapeProvider.notifier).selectShape(null);
    }
  }

  void rotateShape(String id, double angle) {
    state = state.map((e) {
      if (e.id == id) {
        final n = e.copyWith(rotation: angle);
        return _fits(n) ? _clamp(n) : e;
      }
      return e;
    }).toList();
  }

  void reSizeShape(String id, double width, double height) {
    state = state.map((s) {
      if (s.id == id) {
        final n = s.copyWith(width: width, height: height);
        return _fits(n) ? _clamp(n) : s;
      }
      return s;
    }).toList();
  }

  void moveShape(String id, double left, double top) {
    state = state.map((shape) {
      if (shape.id == id) return _clamp(shape.copyWith(left: left, top: top));
      return shape;
    }).toList();
  }

  void nudge(String id, double dx, double dy) {
    final s = _find(id);
    if (s == null) return;
    moveShape(id, s.left + dx, s.top + dy);
  }

  /// width maathum, ratio apdiye irukkum
  void setWidth(String id, double w) {
    final s = _find(id);
    if (s == null) return;
    reSizeShape(id, w, w * s.height / s.width);
  }

  void changeColor(String id, Color c) => update(id, (s) => s.copyWith(color: c));
  void setOpacity(String id, double v) => update(id, (s) => s.copyWith(opacity: v));

  void setShadowColor(String id, Color? c) =>
      update(id, (s) => s.copyWith(shadowColor: c, clearShadow: c == null));

  void setStrokeColor(String id, Color? c) =>
      update(id, (s) => s.copyWith(strokeColor: c, clearStroke: c == null));

  void setStrokeSize(String id, double v) =>
      update(id, (s) => s.copyWith(strokeSize: v));

  void setPerspective(String id,
      {required bool horizontal, required double value}) {
    update(id, (s) => s.copyWith(
      prespectiveHeight: horizontal ? value : s.prespectiveHeight,
      prespectiveWidth: horizontal ? s.prespectiveWidth : value,
    ));
  }

  void setImage(String id, String path) =>
      update(id, (s) => s.copyWith(imagePath: path));

  void clearShapeImage(String id) =>
      update(id, (s) => s.copyWith(clearImage: true));

  void clear() => state = [];

  void restore(dynamic s) => state = s;
}