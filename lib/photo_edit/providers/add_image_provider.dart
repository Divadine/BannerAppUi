
import 'dart:io';
import 'dart:math';

import 'package:banner_app/photo_edit/models/add_image_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedAddImageProvider = NotifierProvider<SelectedImageNotifier,String?>(SelectedImageNotifier.new);
final addImageProvider = NotifierProvider<AddImageProvider,List<AddImageModel>>(AddImageProvider.new);
class SelectedImageNotifier extends Notifier<String?> {
  @override
  String? build() {
    return null;
  }

  void selectImage(String? id){
    state = id;
  }
}
class AddImageProvider  extends Notifier<List<AddImageModel>>{

  @override
  List<AddImageModel> build() {
    return [];
  }

  static const double canvasW = 350;
  static const double canvasH = 500;


  double bound(AddImageModel p) {
    return p.size * (cos(p.rotation).abs() + sin(p.rotation).abs());
  }
  bool fits(AddImageModel p) {
    final b = bound(p);
    return b <= canvasW;
  }
  AddImageModel clamp(AddImageModel p) {
    final b = bound(p);
    final cx = (p.left + p.size / 2).clamp(b / 2, canvasW - b / 2).toDouble();
    final cy = (p.top + p.size / 2).clamp(b / 2, canvasH - b / 2).toDouble();
    return p.copyWith(left: cx - p.size / 2, top: cy - p.size / 2);
  }

  void addImage(File file){
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    state = [...state, AddImageModel(id: id, file: file)];
    ref.read(selectedAddImageProvider.notifier).selectImage(id);
  }

  void deleteImage(String? id){
    state = state.where((e) => e.id != id).toList();
    if (ref.read(selectedAddImageProvider) == id) {
      ref.read(selectedAddImageProvider.notifier).selectImage(null);
    }
  }

  void moveImage(String id, double left, double top){
    state = state.map((p) => p.id == id ? clamp(p.copyWith(left: left, top: top)) : p).toList();
  }

  void rotateImage(String id, double angle){
    state = state.map((p) {
      if (p.id != id) return p;
      final n = p.copyWith(rotation: angle);
      return fits(n) ? clamp(n) : p;
    }).toList();
  }

  void reSizeImage(String id, double size){
    state = state.map((p) {
      if (p.id != id) return p;
      final n = p.copyWith(size: size);
      return fits(n) ? clamp(n) : p;
    }).toList();

  }


  void updateImage(String id, AddImageModel Function(AddImageModel) fn) {
    state = state.map((p) => p.id == id ? fn(p) : p).toList();
  }

  void nudge(String id, double dx, double dy) {
    state = state
        .map((p) => p.id == id
        ? clamp(p.copyWith(left: p.left + dx, top: p.top + dy))
        : p)
        .toList();
  }

  void replaceFile(String id, File f) =>
      updateImage(id, (p) => p.copyWith(file: f));

  void clear() => state = [];

  void restore(dynamic s) => state = s;
}