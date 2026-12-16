import 'package:banner_app/photo_edit/models/text_model.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/widgets/curved_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class TextLayersView extends ConsumerWidget {
  const TextLayersView({super.key});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layers = ref.watch(textProvider);
    final selectedId = ref.watch(selectedTextProvider);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (final layer in layers)
          Positioned(
            left: layer.offset.dx,
            top: layer.offset.dy,
            child: _TextItem(layer: layer, selected: layer.id == selectedId),
          ),
      ],
    );
  }
}
final Map<String, GlobalKey> textKeys = {};
class _TextItem extends ConsumerWidget {
  final TextModel layer;
  final bool selected;
   _TextItem({required this.layer, required this.selected});

  Matrix4 perspectiveMatrix(double h, double v) {
    const maxAngle = 0.6;
    return Matrix4.identity()
      ..setEntry(3, 2, 0.002)
      ..rotateY(h / 100 * maxAngle)
      ..rotateX(-v / 100 * maxAngle);
  }
  TextAlign get _align => switch (layer.align) {
    1 => TextAlign.center,
    2 => TextAlign.right,
    _ => TextAlign.left,
  };
  Widget _t(TextStyle style) =>
      (layer.curveMode == 0 && layer.curveValue.abs() < 1)
          ? Text(layer.text, style: style, textAlign: _align)
          : CurvedText(
        text: layer.text,
        style: style,
        mode: layer.curveMode,
        curve: layer.curveValue,
      );

  Widget _buildText() {
    final hasStroke = layer.strokeColor != null && layer.strokeSize > 0;
    final hasGradient = layer.gradient != null;
    final hasShadow = layer.shadowColor != null;

    final separateShadow = hasShadow && (hasStroke || hasGradient);

    final fill = hasGradient
        ? ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) =>
          layer.gradient!.toGradient().createShader(bounds),
      child: _t(TextStyle(color: Colors.white, fontSize: layer.fontSize)),
    )
        : _t(TextStyle(
      color: layer.color,
      fontSize: layer.fontSize,
      shadows: separateShadow ? null : layer.shadows,
    ));

    final layers = [
      if (separateShadow)
        _t(TextStyle(
          color: Colors.transparent,
          fontSize: layer.fontSize,
          shadows: layer.shadows,
        )),
      if (hasStroke)
        _t(TextStyle(
          fontSize: layer.fontSize,
          foreground: Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = layer.strokeWidth
            ..strokeJoin = StrokeJoin.round
            ..color = layer.strokeColor!,
        )),
      fill,
    ];

    return layers.length == 1 ? fill : Stack(children: layers);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(textProvider.notifier);

    return KeyedSubtree(
      key: textKeys.putIfAbsent(layer.id, () => GlobalKey()),
      child: Transform.rotate(
        angle: layer.rotation,
        child: Stack(
          children: [
            // text + border
            GestureDetector(
              onTap: () =>ref.read(selectedTextProvider.notifier).selectedText(layer.id),
      
              onPanStart: (_) =>ref.read(selectedTextProvider.notifier).selectedText(layer.id),
      
              onPanUpdate: (d) => notifier.moveText(layer.id, d.delta),
      
              child: Container(
                margin: const EdgeInsets.all(15),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: selected? Border.all(color: Colors.black, width: 1)  : null,
                ),
                child: Transform(
                  alignment: Alignment.center,
                  transform: perspectiveMatrix(
                    layer.prespectiveHeight,
                    layer.prespectiveWidth,
                  ),
                  child: Opacity(
                    opacity: layer.opacity,
                    child: _buildText(),
                  ),
                ),
              ),
            ),
            if (selected) ...[
              // close - top left
              Positioned(
                left: 0,
                top: 0,
                child: _Handle(
                  icon: Icons.close,
                  onTap: () => notifier.clearText(layer.id),
                ),
              ),
              // move - top right
              Positioned(
                right: 0,
                top: 0,
                child: _Handle(
                  icon: Icons.open_with,
                  onPanUpdate: (d) => notifier.moveText(layer.id, d.delta),
                ),
              ),
              // rotate - bottom left
              Positioned(
                left: 0,
                bottom: 0,
                child: _Handle(
                  icon: Icons.rotate_right,
                  onPanUpdate: (d) => notifier.rotateText(layer.id, d.delta),
                ),
              ),
              // resize - bottom right
              Positioned(
                right: 0,
                bottom: 0,
                child: _Handle(
                  icon: Icons.open_in_full,
                  onPanUpdate: (d) => notifier.reSizeText(layer.id, d.delta),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Handle extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final  Function(DragUpdateDetails)? onPanUpdate;
   const _Handle({required this.icon, this.onTap, this.onPanUpdate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onPanUpdate: onPanUpdate,
      child: Container(
        width: 26,
        height: 26,
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 15, color: Colors.white),
      ),
    );
  }
}