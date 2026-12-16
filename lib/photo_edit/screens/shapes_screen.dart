import 'dart:io';
import 'dart:math';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/models/shape_layers.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/widgets/shape_paniter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShapeLayerView extends ConsumerWidget {
  const ShapeLayerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shapes = ref.watch(shapeProvider);
    return Stack(
      children: shapes.map((s) => ShapeItem(key: ValueKey(s.id), shape: s)).toList(),
    );
  }
}

class ShapeItem extends ConsumerStatefulWidget {
  const ShapeItem({super.key, required this.shape});
  final ShapeLayers shape;

  @override
  ConsumerState<ShapeItem> createState() => _ShapeItemState();
}

class _ShapeItemState extends ConsumerState<ShapeItem> {
  final _boxKey = GlobalKey();
  static const double r = 12;

  @override
  Widget build(BuildContext context) {
    final s = widget.shape;
    final selected = ref.watch(selectedShapeProvider) == s.id;
    final notifier = ref.read(shapeProvider.notifier);
    final hasImage = s.imagePath != null;

    return Positioned(
      left: s.left - r,
      top: s.top - r,
      child: Transform.rotate(
        angle: s.rotation,
        child: SizedBox(
          key: _boxKey,
          width: s.width + 2 * r,
          height: s.height + 2 * r,
          child: ColoredBox(
            color: Colors.transparent,
            child: Stack(
              children: [
                // shape + border
                Positioned(
                  left: r,
                  top: r,
                  width: s.width,
                  height: s.height,
                  child: GestureDetector(
                    onTap: () =>
                        ref.read(selectedShapeProvider.notifier).selectShape(s.id),
                    onPanStart: (_) =>
                        ref.read(selectedShapeProvider.notifier).selectShape(s.id),
                    onPanUpdate: (d) => notifier.moveShape(
                        s.id, s.left + d.delta.dx, s.top + d.delta.dy),
                    child: Container(
                      decoration: selected
                          ? BoxDecoration(border: Border.all(color: AppColors.black))
                          : null,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.002)
                          ..rotateY(s.prespectiveHeight / 100 * 0.6)
                          ..rotateX(-s.prespectiveWidth / 100 * 0.6),
                        child: Opacity(
                          opacity: s.opacity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // shadow + fill (+ stroke when there is no image)
                              CustomPaint(
                                painter: ShapePainter(
                                  type: s.type,
                                  color: s.color,
                                  strokeColor: hasImage ? null : s.strokeColor,
                                  strokeWidth: s.strokeWidth,
                                  shadowColor: s.shadowColor,
                                  shadowBlur: s.shadowBlur,
                                  shadowOffset: s.shadowOffset,
                                ),
                              ),
                              // image inside the shape
                              if (hasImage)
                                ClipPath(
                                  clipper: ShapeClipper(s.type),
                                  child: Image.file(
                                    File(s.imagePath!),
                                    fit: BoxFit.cover,
                                    gaplessPlayback: true,
                                  ),
                                ),
                              // stroke must be above the image
                              if (hasImage && s.strokeColor != null)
                                CustomPaint(
                                  painter: ShapePainter(
                                    type: s.type,
                                    color: Colors.transparent,
                                    strokeColor: s.strokeColor,
                                    strokeWidth: s.strokeWidth,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                if (selected) ...[
                  // Close (top-left)
                  Positioned(
                    left: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: () => notifier.deleteShape(s.id),
                      child: _handle(Icons.close),
                    ),
                  ),

                  // Move (top-right)
                  Positioned(
                    left: s.width,
                    top: 0,
                    child: GestureDetector(
                      onPanUpdate: (d) => notifier.moveShape(
                          s.id, s.left + d.delta.dx, s.top + d.delta.dy),
                      child: _handle(Icons.open_with),
                    ),
                  ),

                  // Rotate (bottom-left)
                  Positioned(
                    left: 0,
                    top: s.height,
                    child: GestureDetector(
                      onPanUpdate: (d) {
                        final box =
                        _boxKey.currentContext!.findRenderObject() as RenderBox;
                        final c = box.localToGlobal(box.size.center(Offset.zero));
                        final g = d.globalPosition;
                        final base = atan2(s.height / 2, -s.width / 2);
                        notifier.rotateShape(
                            s.id, atan2(g.dy - c.dy, g.dx - c.dx) - base);
                      },
                      child: _handle(Icons.rotate_right),
                    ),
                  ),

                  // Resize (bottom-right)
                  Positioned(
                    left: s.width,
                    top: s.height,
                    child: GestureDetector(
                      onPanUpdate: (d) {
                        final a = s.rotation;
                        final dx = d.delta.dx * cos(a) + d.delta.dy * sin(a);
                        final dy = -d.delta.dx * sin(a) + d.delta.dy * cos(a);
                        notifier.reSizeShape(
                            s.id, max(40, s.width + dx), max(40, s.height + dy));
                      },
                      child: _handle(Icons.open_in_full),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _handle(IconData icon) {
    return Container(
      width: r * 2,
      height: r * 2,
      decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}