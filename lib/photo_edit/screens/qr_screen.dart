import 'dart:math';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/models/qr_model.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';


class QrLayerView extends ConsumerWidget {
  const QrLayerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final qrs = ref.watch(qrProvider);
    return Stack(
      children: qrs.map((q) => QrItem(qr: q)).toList(),
    );
  }
}

class QrItem extends ConsumerStatefulWidget {
  const QrItem({super.key, required this.qr});
  final QrModel qr;

  @override
  ConsumerState<QrItem> createState() => _QrItemState();
}

class _QrItemState extends ConsumerState<QrItem> {
  final _boxKey = GlobalKey();
  static const double r = 10;

  void select() {
    ref.read(selectedQrProvider.notifier).selectedQr(widget.qr.id);
    ref.read(selectedShapeProvider.notifier).selectShape(null);
  }

  @override
  Widget build(BuildContext context) {
    final  q = widget.qr;
    final selected = ref.watch(selectedQrProvider) == q.id;
    final notifier = ref.read(qrProvider.notifier);

    return Positioned(
      left: q.left - r,
      top: q.top - r,
      child: Transform.rotate(
        angle: q.rotation,
        child: SizedBox(
          key: _boxKey,
          width: q.size + 2 * r,
          height: q.size + 2 * r,
          child: Stack(
            children: [
              Positioned(
                left: r,
                top: r,
                width: q.size,
                height: q.size,
                child: GestureDetector(
                  onTap: select,
                  onPanStart: (_) => select(),
                  onPanUpdate: (d) => notifier.moveQr(q.id, q.left + d.delta.dx, q.top + d.delta.dy),

                  child: Container(
                    decoration: selected
                        ? BoxDecoration(border: Border.all(color: Colors.black))
                        : null,
                    child: QrImageView(
                      data: q.data,
                      backgroundColor: AppColors.white,
                      padding:  EdgeInsets.all(10),
                    ),
                  ),
                ),
              ),
              if (selected) ...[
                Positioned(
                  left: 0,
                  top: 0,
                  child: GestureDetector(
                    onTap: () => notifier.deleteQr(q.id),
                    child: handle(Icons.close),
                  ),
                ),
                Positioned(
                  left: q.size,
                  top: 0,
                  child: GestureDetector(
                    onPanUpdate: (d) => notifier.moveQr(
                        q.id, q.left + d.delta.dx, q.top + d.delta.dy),
                    child: handle(Icons.open_with),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: q.size,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      final box =
                      _boxKey.currentContext!.findRenderObject() as RenderBox;
                      final c = box.localToGlobal(box.size.center(Offset.zero));
                      final g = d.globalPosition;
                      final base = atan2(q.size / 2, -q.size / 2);
                      notifier.rotateQr(
                          q.id, atan2(g.dy - c.dy, g.dx - c.dx) - base);
                    },
                    child: handle(Icons.rotate_right),
                  ),
                ),
                Positioned(
                  left: q.size,
                  top: q.size,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      final delta = (d.delta.dx + d.delta.dy) / 2;
                      notifier.reSizeQr(q.id, max(50, q.size + delta));
                    },
                    child: handle(Icons.open_in_full),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget handle(IconData icon) => Container(
    width: r * 2,
    height: r * 2,
    decoration: const BoxDecoration(
      color: Colors.black,
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: Colors.white, size: 20),
  );
}