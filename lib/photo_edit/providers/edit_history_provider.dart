import 'package:banner_app/photo_edit/enums/filter_types.dart';
import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class BaseSnapshot {
  final String? croppedPath;
  final BaseTransform transform;
  final ImageFilterType filter;
  final double strokeSize;
  final Color strokeColor;

  /// [qr, text, shape, picture, pencil]
  final List<dynamic> layers;

  final List<String> order;
  final Set<String> hidden;
  final Set<String> locked;

  const BaseSnapshot({
    required this.croppedPath,
    required this.transform,
    required this.filter,
    required this.strokeSize,
    required this.strokeColor,
    required this.layers,
    required this.order,
    required this.hidden,
    required this.locked,
  });

  bool sameAs(BaseSnapshot o) =>
      croppedPath == o.croppedPath &&
          transform.dx == o.transform.dx &&
          transform.dy == o.transform.dy &&
          transform.scale == o.transform.scale &&
          transform.rotation == o.transform.rotation &&
          transform.flipH == o.transform.flipH &&
          transform.flipV == o.transform.flipV &&
          filter == o.filter &&
          strokeSize == o.strokeSize &&
          strokeColor == o.strokeColor &&
          listEquals(order, o.order) &&
          setEquals(hidden, o.hidden) &&
          setEquals(locked, o.locked) &&
          List.generate(layers.length, (i) => identical(layers[i], o.layers[i]))
              .every((e) => e);
}

class EditHistoryState {
  final List<BaseSnapshot> stack;
  final int index;
  const EditHistoryState([this.stack = const [], this.index = -1]);

  BaseSnapshot? get current =>
      (index >= 0 && index < stack.length) ? stack[index] : null;
  bool get canUndo => index > 0;
  bool get canRedo => index >= 0 && index < stack.length - 1;
}

class EditHistoryNotifier extends StateNotifier<EditHistoryState> {
  EditHistoryNotifier() : super(const EditHistoryState());
  static const _max = 50;

  void push(BaseSnapshot s) {
    final cur = state.current;
    if (cur != null && cur.sameAs(s)) return;
    final list = [...state.stack.sublist(0, state.index + 1), s];
    if (list.length > _max) list.removeAt(0);
    state = EditHistoryState(list, list.length - 1);
  }

  void moveTo(int i) => state = EditHistoryState(state.stack, i);
}

final editHistoryProvider =
StateNotifierProvider.autoDispose<EditHistoryNotifier, EditHistoryState>(
        (ref) => EditHistoryNotifier());


// import 'package:banner_app/photo_edit/enums/filter_types.dart';
// import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
//
// class BaseSnapshot {
//   final String? croppedPath;
//   final BaseTransform transform;
//   final ImageFilterType filter;
//   final double strokeSize;
//   final Color strokeColor;
//
//   /// [qr, text, shape, picture, pencil] states
//   final List<dynamic> layers;
//
//   const BaseSnapshot({
//     required this.croppedPath,
//     required this.transform,
//     required this.filter,
//     required this.strokeSize,
//     required this.strokeColor,
//     required this.layers,
//   });
//
//   bool sameAs(BaseSnapshot o) =>
//       croppedPath == o.croppedPath &&
//           transform.dx == o.transform.dx &&
//           transform.dy == o.transform.dy &&
//           transform.scale == o.transform.scale &&
//           transform.rotation == o.transform.rotation &&
//           transform.flipH == o.transform.flipH &&
//           transform.flipV == o.transform.flipV &&
//           filter == o.filter &&
//           strokeSize == o.strokeSize &&
//           strokeColor == o.strokeColor &&
//           List.generate(layers.length, (i) => identical(layers[i], o.layers[i]))
//               .every((e) => e);
// }
//
// class EditHistoryState {
//   final List<BaseSnapshot> stack;
//   final int index;
//   const EditHistoryState([this.stack = const [], this.index = -1]);
//
//   BaseSnapshot? get current =>
//       (index >= 0 && index < stack.length) ? stack[index] : null;
//   bool get canUndo => index > 0;
//   bool get canRedo => index >= 0 && index < stack.length - 1;
// }
//
// class EditHistoryNotifier extends StateNotifier<EditHistoryState> {
//   EditHistoryNotifier() : super(const EditHistoryState());
//   static const _max = 50;
//
//   void push(BaseSnapshot s) {
//     final cur = state.current;
//     if (cur != null && cur.sameAs(s)) return;
//
//     // a new edit after undo throws away the redo branch
//     final list = [...state.stack.sublist(0, state.index + 1), s];
//     if (list.length > _max) list.removeAt(0);
//     state = EditHistoryState(list, list.length - 1);
//   }
//
//   void moveTo(int i) => state = EditHistoryState(state.stack, i);
// }
//
// final editHistoryProvider =
// StateNotifierProvider.autoDispose<EditHistoryNotifier, EditHistoryState>(
//         (ref) => EditHistoryNotifier());