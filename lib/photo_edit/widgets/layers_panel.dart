import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/layers_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/shape_paniter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class _Entry {
  final String id;
  final Widget preview;
  final VoidCallback onDelete, onSelect, onDeselect;
  _Entry(this.id, this.preview, this.onDelete, this.onSelect, this.onDeselect);
}

class LayersPanel extends ConsumerWidget {
  const LayersPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = ref.watch(hiddenLayersProvider);
    final locked = ref.watch(lockedLayersProvider);

    final byId = <String, _Entry>{
      for (final t in ref.watch(textProvider))
        t.id: _Entry(
          t.id,
          Text(t.text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Colors.black87)),
              () => ref.read(textProvider.notifier).clearText(t.id),
              () => ref.read(selectedTextProvider.notifier).selectedText(t.id),
              () => ref.read(selectedTextProvider.notifier).selectedText(null),
        ),
      for (final s in ref.watch(shapeProvider))
        s.id: _Entry(
          s.id,
          SizedBox(
            width: 34,
            height: 34,
            child: CustomPaint(
              painter: ShapePainter(
                  type: s.type, color: s.color, strokeColor: Colors.black26),
            ),
          ),
              () => ref.read(shapeProvider.notifier).deleteShape(s.id),
              () => ref.read(selectedShapeProvider.notifier).selectShape(s.id),
              () => ref.read(selectedShapeProvider.notifier).selectShape(null),
        ),
      for (final p in ref.watch(addImageProvider))
        p.id: _Entry(
          p.id,
          Image.file(p.file, fit: BoxFit.contain),
              () => ref.read(addImageProvider.notifier).deleteImage(p.id),
              () => ref.read(selectedAddImageProvider.notifier).selectImage(p.id),
              () => ref.read(selectedAddImageProvider.notifier).selectImage(null),
        ),
      for (final q in ref.watch(qrProvider))
        q.id: _Entry(
          q.id,
          const Icon(Icons.qr_code_2, size: 34, color: Colors.black87),
              () => ref.read(qrProvider.notifier).deleteQr(q.id),
              () => ref.read(selectedQrProvider.notifier).selectedQr(q.id),
              () => ref.read(selectedQrProvider.notifier).selectedQr(null),
        ),
    };

    // top first
    final shown = [
      for (final id in mergedOrder(ref).reversed)
        if (byId[id] != null) byId[id]!
    ];

    return Container(
      color: Colors.black54,
      child: shown.isEmpty
          ? const Center(
          child: Text('No layers',
              style: TextStyle(color: Colors.white70, fontSize: 12)))
          : ReorderableListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: shown.length,
        proxyDecorator: (child, i, a) =>
            Material(color: Colors.transparent, child: child),
        onReorder: (oldI, newI) {
          if (newI > oldI) newI -= 1;
          final ids = [for (final e in shown) e.id]; // top first
          ids.insert(newI, ids.removeAt(oldI));
          ref.read(layerOrderProvider.notifier).state =
              ids.reversed.toList(); // bottom -> top
        },
        itemBuilder: (_, i) {
          final e = shown[i];
          final isHidden = hidden.contains(e.id);
          final isLocked = locked.contains(e.id);

          return GestureDetector(
            key: ValueKey(e.id),
            onTap: () {
              if (!isHidden && !isLocked) e.onSelect();
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: Opacity(
                      opacity: isHidden ? 0.35 : 1,
                      child: Center(child: e.preview),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _btn(Icons.delete_outline, () {
                        e.onDeselect();
                        e.onDelete();
                      }),
                      _btn(
                        isHidden
                            ? Icons.visibility_off
                            : Icons.visibility_outlined,
                            () {
                          if (!isHidden) e.onDeselect();
                          toggleId(ref, hiddenLayersProvider, e.id);
                        },
                      ),
                      _btn(
                        isLocked ? Icons.lock : Icons.lock_open,
                            () {
                          if (!isLocked) e.onDeselect();
                          toggleId(ref, lockedLayersProvider, e.id);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback onTap) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Icon(icon, size: 18, color: Colors.black87),
    ),
  );
}