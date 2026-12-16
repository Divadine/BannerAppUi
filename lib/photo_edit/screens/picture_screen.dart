import 'dart:math';
import 'dart:ui' as ui;
import 'package:banner_app/photo_edit/enums/filter_types.dart';
import 'package:banner_app/photo_edit/models/add_image_model.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_image_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
import '../widgets/picture_edit_properties.dart';

class PictureLayerView extends ConsumerWidget {
  const PictureLayerView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pics = ref.watch(addImageProvider);
    return Stack(children: pics.map((p) => PictureItem(picture: p)).toList());
  }
}

class PictureItem extends ConsumerStatefulWidget {
  const PictureItem({super.key, required this.picture});
  final AddImageModel picture;

  @override
  ConsumerState<PictureItem> createState() => _PictureItemState();
}

class _PictureItemState extends ConsumerState<PictureItem> {
  final _boxKey = GlobalKey();
  static const double r = 10;

  void select() {
    ref.read(selectedAddImageProvider.notifier).selectImage(widget.picture.id);
    ref.read(selectedQrProvider.notifier).selectedQr(null);
    ref.read(selectedShapeProvider.notifier).selectShape(null);
    ref.read(selectedTextProvider.notifier).selectedText(null);
    ref.read(imageSelectedProvider.notifier).select(false);
  }
  void toggleSelect() {
    final isSelected = ref.read(selectedAddImageProvider) == widget.picture.id;
    if (isSelected) {
      ref.read(selectedAddImageProvider.notifier).selectImage(null);
      ref.read(selectedPictureTabProvider.notifier).state = null;
    } else {
      select();
    }
  }
  Widget _buildEffects(AddImageModel p) {
    Widget img = Image.file(p.file, fit: BoxFit.contain);
    if (p.filter != ImageFilterType.none) {
      img = ColorFiltered(
        colorFilter: ColorFilter.matrix(p.filter.matrix),
        child: img,
      );
    }

    if (p.tint != null) {
      img = ColorFiltered(
        colorFilter:
        ColorFilter.mode(p.tint!.withValues(alpha: 0.5), BlendMode.srcATop),
        child: img,
      );
    }

    // stroke
    if (p.strokeSize > 0) {
      final w = p.strokeSize / 100 * 12; // 100% = 12px
      const steps = 16;
      img = Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < steps; i++)
            Transform.translate(
              offset: Offset(
                cos(2 * pi * i / steps) * w,
                sin(2 * pi * i / steps) * w,
              ),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(p.strokeColor, BlendMode.srcIn),
                child: Image.file(p.file, fit: BoxFit.contain),
              ),
            ),
          img,
        ],
      );
    }

    // shadow (stroke-um serndhu shadow varum)
    if (p.shadowColor != null) {
      img = Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: p.shadowOffset,
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                  sigmaX: p.shadowBlur, sigmaY: p.shadowBlur),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(p.shadowColor!, BlendMode.srcIn),
                child: img,
              ),
            ),
          ),
          img,
        ],
      );
    }

    // return Transform(
    //   alignment: Alignment.center,
    //   transform: Matrix4.identity()
    //     ..setEntry(3, 2, 0.001)
    //     ..rotateX(p.perspectiveX)
    //     ..rotateY(p.perspectiveY),
    //     ..scale(p.flipH ? -1.0 : 1.0, p.flipV ? -1.0 : 1.0, 1.0),
    //   child: img,
    // );
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(p.perspectiveX)
        ..rotateY(p.perspectiveY)
        ..scale(p.flipH ? -1.0 : 1.0, p.flipV ? -1.0 : 1.0, 1.0),
      child: img,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.picture;
    final selected = ref.watch(selectedAddImageProvider) == p.id;
    final notifier = ref.read(addImageProvider.notifier);

    return Positioned(
      left: p.left - r,
      top: p.top - r,
      child: Transform.rotate(
        angle: p.rotation,
        child: SizedBox(
          key: _boxKey,
          width: p.size + 2 * r,
          height: p.size + 2 * r,
          child: Stack(
            children: [
              Positioned(
                left: r,
                top: r,
                width: p.size,
                height: p.size,
                child: GestureDetector(
                  onTap: toggleSelect,
                  onPanStart: (_) => select(),
                  onPanUpdate: (d) => notifier.moveImage(
                      p.id, p.left + d.delta.dx, p.top + d.delta.dy),
                  child: Container(
                    decoration: selected
                        ? BoxDecoration(border: Border.all(color: Colors.black))
                        : null,
                    child: _buildEffects(p),
                  ),
                ),
              ),
              if (selected) ...[
                Positioned(
                  left: 0,
                  top: 0,
                  child: GestureDetector(
                    onTap: () => notifier.deleteImage(p.id),
                    child: handle(Icons.close),
                  ),
                ),
                Positioned(
                  left: p.size,
                  top: 0,
                  child: GestureDetector(
                    onPanUpdate: (d) => notifier.moveImage(
                        p.id, p.left + d.delta.dx, p.top + d.delta.dy),
                    child: handle(Icons.open_with),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: p.size,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      final box = _boxKey.currentContext!.findRenderObject()
                      as RenderBox;
                      final c = box.localToGlobal(box.size.center(Offset.zero));
                      final g = d.globalPosition;
                      final base = atan2(p.size / 2, -p.size / 2);
                      notifier.rotateImage(
                          p.id, atan2(g.dy - c.dy, g.dx - c.dx) - base);
                    },
                    child: handle(Icons.rotate_right),
                  ),
                ),
                Positioned(
                  left: p.size,
                  top: p.size,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      final delta = (d.delta.dx + d.delta.dy) / 2;
                      notifier.reSizeImage(p.id, max(50, p.size + delta));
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
    decoration:
    const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
    child: Icon(icon, color: Colors.white, size: 20),
  );
}