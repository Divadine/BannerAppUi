import 'dart:io';
import 'dart:ui';

import 'package:banner_app/photo_edit/enums/image_edit.dart';
import 'package:banner_app/photo_edit/models/image_edit_layer_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';


class PictureLayersNotifier extends Notifier<List<PictureLayerModel>> {
  @override
  List<PictureLayerModel> build() => [];

  void add(File file) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    state = [...state, PictureLayerModel(id: id, file: file)];
    ref.read(selectedPictureIdProvider.notifier).state = id;
  }

  void update(String id, PictureLayerModel Function(PictureLayerModel) fn) {
    state = [for (final l in state) l.id == id ? fn(l) : l];
  }

  void remove(String id) {
    state = state.where((l) => l.id != id).toList();
    if (ref.read(selectedPictureIdProvider) == id) {
      ref.read(selectedPictureIdProvider.notifier).state = null;
    }
  }

  // ---- idhu thaan neenga kettadhu ----
  void setShadow(String id, Color? color) {
    state = [
      for (final l in state)
        if (l.id == id)
          (color == null
              ? l.copyWith(clearShadow: true)
              : l.copyWith(shadowColor: color))
        else
          l,
    ];
  }
}

final pictureLayersProvider =
NotifierProvider<PictureLayersNotifier, List<PictureLayerModel>>(
    PictureLayersNotifier.new);

// ---------- Selection + tab ----------
final selectedPictureIdProvider = StateProvider<String?>((ref) => null);



final selectedPictureTabProvider =
StateProvider<PictureTab>((ref) => PictureTab.edit);