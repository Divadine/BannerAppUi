import 'dart:async';
import 'dart:math';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/prespective_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const Color _panelBg =AppColors.propertiesBg;
const Color _blue = AppColors.primaryButton;

Widget _shell(Widget child, {double height = 80}) => Container(
  height: height,
  width: double.infinity,
  color: _panelBg,
  alignment: Alignment.center,
  child: child,
);

Widget _arrows({
  required VoidCallback up,
  required VoidCallback down,
  required VoidCallback left,
  required VoidCallback right,
}) =>
    _shell(
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ArrowButton(icon: Icons.keyboard_arrow_up, onStep: up),
          const SizedBox(width: 16),
          _ArrowButton(icon: Icons.keyboard_arrow_down, onStep: down),
          const SizedBox(width: 16),
          _ArrowButton(icon: Icons.keyboard_arrow_left, onStep: left),
          const SizedBox(width: 16),
          _ArrowButton(icon: Icons.keyboard_arrow_right, onStep: right),
        ],
      ),
    );

/// press panna highlight, pidichukitta repeat
class _ArrowButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onStep;
  const _ArrowButton({required this.icon, required this.onStep});

  @override
  State<_ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<_ArrowButton> {
  Timer? _timer;
  bool _pressed = false;

  void _start() {
    setState(() => _pressed = true);
    widget.onStep();
    _timer?.cancel();
    _timer =
        Timer.periodic(const Duration(milliseconds: 80), (_) => widget.onStep());
  }

  void _stop() {
    _timer?.cancel();
    if (mounted) setState(() => _pressed = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _start(),
      onTapUp: (_) => _stop(),
      onTapCancel: _stop,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: _pressed ? const Color(0xFFE3E6FF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _pressed ? _blue : Colors.grey.shade300,
            width: _pressed ? 1.5 : 1,
          ),
        ),
        child: Icon(widget.icon, color: Colors.black87),
      ),
    );
  }
}

// ───────────────────────── MOVE ─────────────────────────
class ImageMovePanel extends ConsumerWidget {
  final String? pictureId; // null = banner
  const ImageMovePanel({super.key, this.pictureId});

  static const double step = 5;

  void _move(WidgetRef ref, double dx, double dy) {
    final id = pictureId;
    if (id == null) {
      final t = ref.read(baseTransformProvider);
      ref.read(baseTransformProvider.notifier).state = t.copyWith(
        dx: (t.dx + dx).clamp(-350.0, 350.0).toDouble(),
        dy: (t.dy + dy).clamp(-500.0, 500.0).toDouble(),
      );
    } else {
      ref.read(addImageProvider.notifier).nudge(id, dx, dy);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _arrows(
      up: () => _move(ref, 0, -step),
      down: () => _move(ref, 0, step),
      left: () => _move(ref, -step, 0),
      right: () => _move(ref, step, 0),
    );
  }
}

// ───────────────────────── SIZE ─────────────────────────
class ImageSizePanel extends ConsumerWidget {
  final String? pictureId; // null = banner
  const ImageSizePanel({super.key, this.pictureId});

  // banner scale range
  static const double _minScale = 0.5, _maxScale = 3.0;
  // added-picture size range (px)
  static const double _minSize = 50, _maxSize = 350;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = pictureId;
    double percent;

    if (id == null) {
      final t = ref.watch(baseTransformProvider);
      percent = (t.scale - _minScale) / (_maxScale - _minScale) * 100;
    } else {
      final p =
          ref.watch(addImageProvider).where((e) => e.id == id).firstOrNull;
      if (p == null) return const SizedBox.shrink();
      percent = (p.size - _minSize) / (_maxSize - _minSize) * 100;
    }

    return _shell(
      _PanelSlider(
        value: percent,
        onChanged: (v) {
          final f = v / 100;
          if (id == null) {
            final t = ref.read(baseTransformProvider);
            ref.read(baseTransformProvider.notifier).state = t.copyWith(
              scale: _minScale + f * (_maxScale - _minScale),
            );
          } else {
            ref
                .read(addImageProvider.notifier)
                .reSizeImage(id, _minSize + f * (_maxSize - _minSize));
          }
        },
      ),
    );
  }
}

// ───────────────────────── ROTATE ─────────────────────────
class ImageRotatePanel extends ConsumerWidget {
  final String? pictureId; // null = banner
  const ImageRotatePanel({super.key, this.pictureId});

  static const double _maxAngle = pi / 2; // 100% = 90°

  void _setRotation(WidgetRef ref, double r) {
    final id = pictureId;
    if (id == null) {
      final t = ref.read(baseTransformProvider);
      ref.read(baseTransformProvider.notifier).state = t.copyWith(rotation: r);
    } else {
      ref.read(addImageProvider.notifier).rotateImage(id, r);
    }
  }

  /// Only one flip can be active at a time.
  /// Tap the active one again to turn it off.
  void _toggleFlip(WidgetRef ref, {required bool horizontal}) {
    final id = pictureId;
    if (id == null) {
      final t = ref.read(baseTransformProvider);
      final wasActive = horizontal ? t.flipH : t.flipV;
      ref.read(baseTransformProvider.notifier).state = t.copyWith(
        flipH: horizontal && !wasActive,
        flipV: !horizontal && !wasActive,
      );
    } else {
      ref.read(addImageProvider.notifier).updateImage(id, (m) {
        final wasActive = horizontal ? m.flipH : m.flipV;
        return m.copyWith(
          flipH: horizontal && !wasActive,
          flipV: !horizontal && !wasActive,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = pictureId;
    double rotation;
    bool flipH;
    bool flipV;

    if (id == null) {
      final t = ref.watch(baseTransformProvider);
      rotation = t.rotation;
      flipH = t.flipH;
      flipV = t.flipV;
    } else {
      final p = ref.watch(addImageProvider).where((e) => e.id == id).firstOrNull;
      if (p == null) return const SizedBox.shrink();
      rotation = p.rotation;
      flipH = p.flipH;
      flipV = p.flipV;
    }

    final percent =
    (rotation / _maxAngle * 100).clamp(-100.0, 100.0).toDouble();

    return _shell(
      height: 112,
      Column(
        spacing: 10,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 8,
                      activeTrackColor: _blue,
                      inactiveTrackColor: Colors.grey.shade300,
                      thumbColor: Colors.white,
                      overlayShape: SliderComponentShape.noOverlay,
                      thumbShape: RingThumbShape(AppColors.button),
                    ),
                    child: Slider(
                      value: percent,
                      min: -100,
                      max: 100,
                      onChanged: (v) => _setRotation(ref, v / 100 * _maxAngle),
                    ),
                  ),
                ),
                SizedBox(
                  width: 44,
                  child: Text(
                    '${percent.round()}%',
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _flipButton(
                selected: flipH,
                onTap: () => _toggleFlip(ref, horizontal: true),
                icon: AppIconWidget(assetPath: AssetImages.rotateVertical),
              ),
              const SizedBox(width: 16),
              _flipButton(
                selected: flipV,
                onTap: () => _toggleFlip(ref, horizontal: false),
                icon: AppIconWidget(assetPath: AssetImages.rotateHorizontal),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _flipButton({
    required bool selected,
    required VoidCallback onTap,
    required Widget icon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 34,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE3E6FF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? _blue : Colors.grey.shade300,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(child: icon),
      ),
    );
  }
}


// ───────────────────────── TEXT: MOVE ─────────────────────────
class TextMovePanel extends ConsumerWidget {
  const TextMovePanel({super.key});
  static const double step = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    if (id == null) return const SizedBox.shrink();
    final n = ref.read(textProvider.notifier);
    return _arrows(
      up: () => n.moveText(id, const Offset(0, -step)),
      down: () => n.moveText(id, const Offset(0, step)),
      left: () => n.moveText(id, const Offset(-step, 0)),
      right: () => n.moveText(id, const Offset(step, 0)),
    );
  }
}

// ───────────────────────── TEXT: SIZE ─────────────────────────
class TextSizePanel extends ConsumerWidget {
  const TextSizePanel({super.key});
  static const double _min = 10, _max = 100;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    final layer =
        ref.watch(textProvider).where((l) => l.id == id).firstOrNull;
    if (layer == null) return const SizedBox.shrink();

    final percent = ((layer.fontSize - _min) / (_max - _min) * 100)
        .clamp(0.0, 100.0)
        .toDouble();

    return _shell(
      _PanelSlider(
        value: percent,
        onChanged: (v) => ref.read(textProvider.notifier).update(
          layer.id,
              (l) => l.copyWith(fontSize: _min + v / 100 * (_max - _min)),
        ),
      ),
    );
  }
}

// ───────────────────────── TEXT: ROTATE ─────────────────────────
class TextRotatePanel extends ConsumerWidget {
  const TextRotatePanel({super.key});
  static const double _maxAngle = pi; // 100% = 180°

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedTextProvider);
    final layer =
        ref.watch(textProvider).where((l) => l.id == id).firstOrNull;
    if (layer == null) return const SizedBox.shrink();

    final percent =
    (layer.rotation / _maxAngle * 100).clamp(-100.0, 100.0).toDouble();

    return _shell(
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 8,
                  activeTrackColor: _blue,
                  inactiveTrackColor: Colors.grey.shade300,
                  thumbColor: Colors.white,
                  overlayShape: SliderComponentShape.noOverlay,
                  thumbShape: RingThumbShape(AppColors.button),
                ),
                child: Slider(
                  value: percent,
                  min: -100,
                  max: 100,
                  onChanged: (v) => ref.read(textProvider.notifier).update(
                    layer.id,
                        (l) => l.copyWith(rotation: v / 100 * _maxAngle),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text(
                '${percent.round()}%',
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// ───────────────────────── SHAPE: MOVE ─────────────────────────
class ShapeMovePanel extends ConsumerWidget {
  const ShapeMovePanel({super.key});
  static const double step = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedShapeProvider);
    if (id == null) return const SizedBox.shrink();
    final n = ref.read(shapeProvider.notifier);
    return _arrows(
      up: () => n.nudge(id, 0, -step),
      down: () => n.nudge(id, 0, step),
      left: () => n.nudge(id, -step, 0),
      right: () => n.nudge(id, step, 0),
    );
  }
}

// ───────────────────────── SHAPE: SIZE ─────────────────────────
class ShapeSizePanel extends ConsumerWidget {
  const ShapeSizePanel({super.key});
  static const double _min = 40, _max = 300;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedShapeProvider);
    final s = ref.watch(shapeProvider).where((e) => e.id == id).firstOrNull;
    if (s == null) return const SizedBox.shrink();

    final percent =
    ((s.width - _min) / (_max - _min) * 100).clamp(0.0, 100.0).toDouble();

    return _shell(
      _PanelSlider(
        value: percent,
        onChanged: (v) => ref
            .read(shapeProvider.notifier)
            .setWidth(s.id, _min + v / 100 * (_max - _min)),
      ),
    );
  }
}

// ───────────────────────── SHAPE: ROTATE ─────────────────────────
class ShapeRotatePanel extends ConsumerWidget {
  const ShapeRotatePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(selectedShapeProvider);
    final s = ref.watch(shapeProvider).where((e) => e.id == id).firstOrNull;
    if (s == null) return const SizedBox.shrink();

    final percent = (s.rotation / pi * 100).clamp(-100.0, 100.0).toDouble();

    return _shell(
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 8,
                  activeTrackColor: _blue,
                  inactiveTrackColor: Colors.grey.shade300,
                  thumbColor: Colors.white,
                  overlayShape: SliderComponentShape.noOverlay,
                  thumbShape: RingThumbShape(AppColors.button),
                ),
                child: Slider(
                  value: percent,
                  min: -100,
                  max: 100,
                  onChanged: (v) => ref
                      .read(shapeProvider.notifier)
                      .rotateShape(s.id, v / 100 * pi),
                ),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text('${percent.round()}%',
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 11)),
            ),
          ],
        ),
      ),
    );
  }
}

class _PanelSlider extends StatelessWidget {
  final double value; // 0..100
  final ValueChanged<double> onChanged;
  const _PanelSlider({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 8,
                activeTrackColor: _blue,
                inactiveTrackColor: Colors.grey.shade300,
                thumbColor: Colors.white,
                overlayShape: SliderComponentShape.noOverlay,
                thumbShape: RingThumbShape(AppColors.button),
              ),
              child: Slider(
                value: value.clamp(0.0, 100.0),
                min: 0,
                max: 100,
                onChanged: onChanged,
              ),
            ),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '${value.round()}%',
              textAlign: TextAlign.right,
              style:  TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}