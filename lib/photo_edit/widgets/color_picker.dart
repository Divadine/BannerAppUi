import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

import '../utils/app_color.dart';

Future<Color?> showPencilColorDialog(BuildContext context, Color initial) {
  return showDialog<Color>(
    context: context,
    builder: (_) => _ColorPickerDialog(initial: initial),
  );
}

class _ColorPickerDialog extends StatefulWidget {
  final Color initial;
  const _ColorPickerDialog({required this.initial});

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {

  late HSVColor hsv = HSVColor.fromColor(widget.initial);

  static const _hueColors = [
    Color(0xFFFF0000), Color(0xFFFFFF00), Color(0xFF00FF00),
    Color(0xFF00FFFF), Color(0xFF0000FF), Color(0xFFFF00FF),
    Color(0xFFFF0000),
  ];

  void _updateSV(Offset p, Size size) {
    final s = (p.dx / size.width).clamp(0.0, 1.0);
    final v = (1 - p.dy / size.height).clamp(0.0, 1.0);
    setState(() => hsv = hsv.withSaturation(s).withValue(v));
  }

  void _updateHue(double dx, double width) {
    final h = (dx / width).clamp(0.0, 1.0) * 360;
    setState(() => hsv = hsv.withHue(h >= 360 ? 359.99 : h));
  }

  @override
  Widget build(BuildContext context) {
    final picked = hsv.toColor();
    final changed = picked.toARGB32() != widget.initial.toARGB32();
    const boxH = 155.0;

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [


            LayoutBuilder(builder: (context, constraints) {
              final size = Size(constraints.maxWidth, boxH);
              return GestureDetector(
                onPanDown: (d) => _updateSV(d.localPosition, size),
                onPanUpdate: (d) => _updateSV(d.localPosition, size),
                child: SizedBox(
                  width: size.width,
                  height: boxH,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                Colors.white,
                                HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor(),
                              ]),
                            ),
                            child: const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: hsv.saturation * size.width - 10,
                        top: (1 - hsv.value) * boxH - 10,
                        child: _thumb(picked),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),


            LayoutBuilder(builder: (context, constraints) {
              final w = constraints.maxWidth;
              return GestureDetector(
                onPanDown: (d) => _updateHue(d.localPosition.dx, w),
                onPanUpdate: (d) => _updateHue(d.localPosition.dx, w),
                child: SizedBox(
                  width: w,
                  height: 40,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        height: 10,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                         gradient:  LinearGradient(colors: _hueColors),
                        ),
                      ),
                      Positioned(
                        left: (hsv.hue / 360) * w - 10,
                        child: _thumb(
                            HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor()),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _swatch(widget.initial),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Icon(Icons.arrow_forward, size: 18),
                ),
                _swatch(picked),
              ],
            ),
            const SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: Colors.white,
                  ),
                  onPressed:changed ? () => Navigator.pop(context, picked) : null,

                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _thumb(Color fill) {
    return  Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: fill,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow:  [BoxShadow(color: Colors.black.withAlpha(50), blurRadius: 3)],
      ),
    );
  }


  Widget _swatch(Color color) {
    return Container(
      width: 50,
      height: 30,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: Colors.grey),
      ),
    );
  }
}