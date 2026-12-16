import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/layers_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/screens/picture_screen.dart';
import 'package:banner_app/photo_edit/screens/qr_screen.dart';
import 'package:banner_app/photo_edit/screens/shapes_screen.dart';
import 'package:banner_app/photo_edit/screens/text_layer_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LayersCanvas extends ConsumerWidget {
  const LayersCanvas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = mergedOrder(ref); // bottom -> top
    final hidden = ref.watch(hiddenLayersProvider);
    final locked = ref.watch(lockedLayersProvider);

    final texts = {for (final t in ref.watch(textProvider)) t.id: t};
    final shapes = {for (final s in ref.watch(shapeProvider)) s.id: s};
    final pics = {for (final p in ref.watch(addImageProvider)) p.id: p};
    final qrs = {for (final q in ref.watch(qrProvider)) q.id: q};
    final selectedText = ref.watch(selectedTextProvider);

    Widget wrap(String id, Widget item) => Positioned.fill(
      key: ValueKey(id),
      child: IgnorePointer(
        ignoring: locked.contains(id),
        child: Stack(clipBehavior: Clip.none, children: [item]),
      ),
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (final id in order)
          if (!hidden.contains(id))
            if (qrs[id] != null)
              wrap(id, QrItem(qr: qrs[id]!))
            else if (pics[id] != null)
              wrap(id, PictureItem(picture: pics[id]!))
            else if (shapes[id] != null)
                wrap(id, ShapeItem(shape: shapes[id]!))
              else if (texts[id] != null)
                  wrap(
                    id,
                    Positioned(
                      left: texts[id]!.offset.dx,
                      top: texts[id]!.offset.dy,
                      child: TextItem(
                        layer: texts[id]!,
                        selected: id == selectedText,
                      ),
                    ),
                  ),
      ],
    );
  }
}