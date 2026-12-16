import 'dart:math' as math;
import 'package:banner_app/photo_edit/enums/crop_corners.dart';
import 'package:banner_app/photo_edit/models/crop_ratio.dart';
import 'package:banner_app/photo_edit/models/crop_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final cropProvider =NotifierProvider.autoDispose<CropNotifier, CropState>(CropNotifier.new);


class CropNotifier extends Notifier<CropState> {
  @override
  CropState build() => const CropState();

  Rect _shiftInside(Rect r) {
    final img = state.imgRect;
    double dx = 0, dy = 0;
    if (r.left < img.left) dx = img.left - r.left;
    if (r.right > img.right) dx = img.right - r.right;
    if (r.top < img.top) dy = img.top - r.top;
    if (r.bottom > img.bottom) dy = img.bottom - r.bottom;
    return r.shift(Offset(dx, dy));
  }

  Rect _rectForRatio(Rect img, double r, Offset center) {
    double w = img.width * 0.8;
    double h = w / r;
    if (h > img.height * 0.8) {
      h = img.height * 0.8;
      w = h * r;
    }
    return Rect.fromCenter(center: center, width: w, height: h);
  }


  void setImageRect(Rect img) {
    if (state.imgRect == img) return;

    state = CropState(
      imgRect: img,
      ratio: state.ratio,
      selected: state.selected,
      crop: _rectForRatio(img, state.ratio, img.center),
    );
  }

  void setRatio(int i) {
    final c = state.crop;
    if (c == null) return;

    final r = cropRatios[i].value;
    final next = _rectForRatio(state.imgRect, r, c.center);
    state = state.copyWith(selected: i, ratio: r, crop: _shiftInside(next));
  }

  void move(Offset d) {
    final c = state.crop;
    if (c == null) return;
    state = state.copyWith(crop: _shiftInside(c.shift(d)));
  }

  void resize(CropCorner corner, Offset delta) {
    final r = state.crop;
    if (r == null) return;
    final img = state.imgRect;
    final left = corner == CropCorner.tl || corner == CropCorner.bl;
    final top = corner == CropCorner.tl || corner == CropCorner.tr;


    final anchor = Offset(left ? r.right : r.left, top ? r.bottom : r.top);
    final moving = Offset(left ? r.left : r.right, top ? r.top : r.bottom) + delta;



    final maxW = math.min(
      left ? anchor.dx - img.left : img.right - anchor.dx,
      (top ? anchor.dy - img.top : img.bottom - anchor.dy) * state.ratio,
    );
    final w = math.min(math.max((moving.dx - anchor.dx).abs(), 60.0), maxW);
    final h = w / state.ratio;

    state = state.copyWith(
      crop: Rect.fromPoints(
        anchor,
        Offset(anchor.dx + (left ? -w : w), anchor.dy + (top ? -h : h)),
      ),
    );
  }
}