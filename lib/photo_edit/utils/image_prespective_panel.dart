import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

enum _Axis { horizontal, vertical }

class ImagePerspectivePanel extends ConsumerStatefulWidget {
  final String? pictureId; // null = base image
  const ImagePerspectivePanel({super.key, this.pictureId});

  @override
  ConsumerState<ImagePerspectivePanel> createState() =>
      _ImagePerspectivePanelState();
}

class _ImagePerspectivePanelState extends ConsumerState<ImagePerspectivePanel> {
  static const double _maxRadians = 0.6;
  static const Color _blue = Color(0xFF1A1F9C);

  _Axis axis = _Axis.horizontal;

  StateProvider<double> get _provider => axis == _Axis.horizontal
      ? imagePerspectiveYProvider
      : imagePerspectiveXProvider;

  double _readRadians() {
    final id = widget.pictureId;
    if (id == null) return ref.watch(_provider);
    final pic =
        ref.watch(addImageProvider).where((e) => e.id == id).firstOrNull;
    if (pic == null) return 0;
    return axis == _Axis.horizontal ? pic.perspectiveY : pic.perspectiveX;
  }

  void _writeRadians(double r) {
    final id = widget.pictureId;
    if (id == null) {
      ref.read(_provider.notifier).state = r;
    } else {
      ref.read(addImageProvider.notifier).updateImage(
          id,
              (m) => axis == _Axis.horizontal
              ? m.copyWith(perspectiveY: r)
              : m.copyWith(perspectiveX: r));
    }
  }

  @override
  Widget build(BuildContext context) {
    final radians = _readRadians();
    final percent = (radians / _maxRadians * 100).clamp(-100.0, 100.0);

    return Container(
      color: const Color(0xFFF1F3FF),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _toggle(),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    activeTrackColor: _blue,
                    inactiveTrackColor: Colors.grey.shade300,
                    thumbColor: Colors.white,
                    overlayShape: SliderComponentShape.noOverlay,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 7,
                      elevation: 0,
                    ),
                  ),
                  child: Slider(
                    value: percent.toDouble(),
                    min: -100,
                    max: 100,
                    onChanged: (v) => _writeRadians(v / 100 * _maxRadians),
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
        ],
      ),
    );
  }

  Widget _toggle() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _chip('Horizontal', _Axis.horizontal),
          _chip('Vertical', _Axis.vertical),
        ],
      ),
    );
  }

  Widget _chip(String label, _Axis value) {
    final selected = axis == value;
    return GestureDetector(
      onTap: () => setState(() => axis = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? _blue : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: selected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}

// import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
//
// enum _Axis { horizontal, vertical }
//
// class ImagePerspectivePanel extends ConsumerStatefulWidget {
//   const ImagePerspectivePanel({super.key});
//
//   @override
//   ConsumerState<ImagePerspectivePanel> createState() =>
//       _ImagePerspectivePanelState();
// }
//
// class _ImagePerspectivePanelState extends ConsumerState<ImagePerspectivePanel> {
//   static const double _maxRadians = 0.6; // 100% = 0.6 radians (~34 degree)
//   static const Color _blue = Color(0xFF1A1F9C);
//
//   _Axis axis = _Axis.horizontal;
//
//   // Horizontal -> rotateY provider, Vertical -> rotateX provider
//   StateProvider<double> get _provider => axis == _Axis.horizontal
//       ? imagePerspectiveYProvider
//       : imagePerspectiveXProvider;
//
//   @override
//   Widget build(BuildContext context) {
//     final radians = ref.watch(_provider);
//     final percent = (radians / _maxRadians * 100).clamp(-100.0, 100.0);
//
//     return Container(
//       color: const Color(0xFFF1F3FF),
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _toggle(),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Expanded(
//                 child: SliderTheme(
//                   data: SliderTheme.of(context).copyWith(
//                     trackHeight: 3,
//                     activeTrackColor: _blue,
//                     inactiveTrackColor: Colors.grey.shade300,
//                     thumbColor: Colors.white,
//                     overlayShape: SliderComponentShape.noOverlay,
//                     thumbShape: const RoundSliderThumbShape(
//                       enabledThumbRadius: 7,
//                       elevation: 0,
//                     ),
//                   ),
//                   child: Slider(
//                     value: percent.toDouble(),
//                     min: -100,
//                     max: 100,
//                     onChanged: (v) {
//                       ref.read(_provider.notifier).state =
//                           v / 100 * _maxRadians;
//                     },
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 width: 44,
//                 child: Text(
//                   '${percent.round()}%',
//                   textAlign: TextAlign.right,
//                   style: const TextStyle(fontSize: 11),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _toggle() {
//     return Container(
//       padding: const EdgeInsets.all(3),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _chip('Horizontal', _Axis.horizontal),
//           _chip('Vertical', _Axis.vertical),
//         ],
//       ),
//     );
//   }
//
//   Widget _chip(String label, _Axis value) {
//     final selected = axis == value;
//     return GestureDetector(
//       onTap: () => setState(() => axis = value),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//         decoration: BoxDecoration(
//           color: selected ? _blue : Colors.transparent,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             fontSize: 11,
//             color: selected ? Colors.white : Colors.black87,
//           ),
//         ),
//       ),
//     );
//   }
// }