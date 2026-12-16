import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:banner_app/photo_edit/enums/crop_corners.dart';
import 'package:banner_app/photo_edit/providers/crop_provider.dart';
import 'package:banner_app/photo_edit/widgets/crop_ratio_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/crop_overlay_painter.dart' show CropOverlayPainter;


class CropScreen extends ConsumerStatefulWidget {
  final Uint8List bytes;
  const CropScreen({super.key, required this.bytes});

  @override
  ConsumerState<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends ConsumerState<CropScreen> {
  ui.Image? _img;

  @override
  void initState() {
    super.initState();
    _decode();
  }

  Future<void> _decode() async {
    final codec = await ui.instantiateImageCodec(widget.bytes);
    final frame = await codec.getNextFrame();
    if (mounted) setState(() => _img = frame.image);
  }

  Rect _fit(Size area, ui.Image img) {
    final s = (area.width / img.width) < (area.height / img.height)
        ? area.width / img.width
        : area.height / img.height;
    final w = img.width * s, h = img.height * s;
    return Rect.fromLTWH((area.width - w) / 2, (area.height - h) / 2, w, h);
  }

  Future<void> _done() async {
    final img = _img!;
    final s = ref.read(cropProvider);
    final c = s.crop!;
    final scale = img.width / s.imgRect.width; // screen px -> real image px

    final src = Rect.fromLTWH(
      (c.left - s.imgRect.left) * scale,
      (c.top - s.imgRect.top) * scale,
      c.width * scale,
      c.height * scale,
    );

    final rec = ui.PictureRecorder();
    Canvas(rec).drawImageRect(
      img,
      src,
      Rect.fromLTWH(0, 0, src.width, src.height),
      Paint()..filterQuality = FilterQuality.high,
    );
    final out =
    await rec.endRecording().toImage(src.width.round(), src.height.round());
    final data = await out.toByteData(format: ui.ImageByteFormat.png);
    if (mounted) Navigator.pop(context, data!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    final crop = ref.watch(cropProvider.select((s) => s.crop));
    final imgRect = ref.watch(cropProvider.select((s) => s.imgRect));
    final notifier = ref.read(cropProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Photo',
            style: TextStyle(color: Colors.black, fontSize: 14)),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.black),
            onPressed: crop == null ? null : _done,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _img == null
                ? const Center(child: CircularProgressIndicator())
                : LayoutBuilder(
                builder: (context, box) {
              final fitted = _fit(box.biggest, _img!);
              if (fitted != imgRect) {

                WidgetsBinding.instance.addPostFrameCallback((_) => notifier.setImageRect(fitted));

              }

              return Stack(
                children: [
                  Positioned.fromRect(
                    rect: fitted,
                    child: Image.memory(widget.bytes, fit: BoxFit.fill),
                  ),
                  if (crop != null) ...[
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(
                            painter: CropOverlayPainter(crop)),
                      ),
                    ),

                    Positioned.fromRect(
                      rect: crop,
                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onPanUpdate: (d) => notifier.move(d.delta),
                      ),
                    ),

                    for (final corner in CropCorner.values)
                      _handle(corner, crop, notifier),
                  ],
                ],
              );
            }),
          ),
          const CropRatioBar(),
        ],
      ),
    );
  }

  Widget _handle(CropCorner c, Rect r, CropNotifier notifier) {
    final x = (c == CropCorner.tl || c == CropCorner.bl) ? r.left : r.right;
    final y = (c == CropCorner.tl || c == CropCorner.tr) ? r.top : r.bottom;
    return Positioned(
      left: x - 22,
      top: y - 22,
      width: 50,
      height: 50,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onPanUpdate: (d) => notifier.resize(c, d.delta),

      ),
    );
  }
}