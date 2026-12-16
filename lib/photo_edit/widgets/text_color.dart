import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

Future<Color?> showColorPickerDialog(BuildContext context, Color initial) {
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
  late HSVColor hsv;

  @override
  void initState() {
    super.initState();
    hsv = HSVColor.fromColor(widget.initial);
  }

  //bool get changed => hsv.toColor() != widget.initial;

  bool changed(){
   return hsv.toColor() != widget.initial;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. saturation / brightness square
            SizedBox(
              height: 190,
              child: _SvBox(
                hsv: hsv,
                onChanged: (v) => setState(() => hsv = v),
              ),
            ),
            const SizedBox(height: 16),

            // 2. hue slider
            _HueSlider(
              hsv: hsv,
              onChanged: (v) => setState(() => hsv = v),
            ),
            const SizedBox(height: 18),

            // 3. old -> new
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ColorBox(color: widget.initial),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(Icons.arrow_forward, size: 18),
                ),
                _ColorBox(color: hsv.toColor()),
              ],
            ),
            const SizedBox(height: 18),

            // 4. buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 12,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.button),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel',
                      style: TextStyle(color: AppColors.button)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: AppColors.button,
                    disabledBackgroundColor: const Color(0xFFCBD5E1),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  // color maarina apram mattum Save enable
                  onPressed:
                  changed() ? () => Navigator.pop(context, hsv.toColor()) : null,
                  child: const Text('Save',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorBox extends StatelessWidget {
  final Color color;
  const _ColorBox({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
    );
  }
}

// ---------- saturation (x) / brightness (y) square ----------
class _SvBox extends StatelessWidget {
  final HSVColor hsv;
  final ValueChanged<HSVColor> onChanged;
  const _SvBox({required this.hsv, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final h = c.maxHeight;

      void update(Offset p) {
        final s = (p.dx / w).clamp(0.0, 1.0).toDouble();
        final v = 1 - (p.dy / h).clamp(0.0, 1.0).toDouble();
        onChanged(hsv.withSaturation(s).withValue(v));
      }

      return GestureDetector(
        onPanDown: (d) => update(d.localPosition),
        onPanUpdate: (d) => update(d.localPosition),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // white -> hue (left to right)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(colors: [
                  Colors.white,
                  HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor(),
                ]),
              ),
            ),
            // transparent -> black (top to bottom)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black],
                ),
              ),
            ),
            // thumb
            Positioned(
              left: hsv.saturation * w - 11,
              top: (1 - hsv.value) * h - 11,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 3),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// ---------- hue slider ----------
class _HueSlider extends StatelessWidget {
  final HSVColor hsv;
  final ValueChanged<HSVColor> onChanged;
  const _HueSlider({required this.hsv, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;

      void update(Offset p) {
        final t = (p.dx / w).clamp(0.0, 1.0).toDouble();
        onChanged(hsv.withHue(t * 360));
      }

      return GestureDetector(
        onPanDown: (d) => update(d.localPosition),
        onPanUpdate: (d) => update(d.localPosition),
        child: SizedBox(
          height: 20,
          child: Stack(
            alignment: Alignment.centerLeft,
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  gradient: LinearGradient(
                    colors: [
                      for (int i = 0; i <= 6; i++)
                        HSVColor.fromAHSV(1, i * 60.0, 1, 1).toColor(),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: (hsv.hue / 360) * w - 10,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor(),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}