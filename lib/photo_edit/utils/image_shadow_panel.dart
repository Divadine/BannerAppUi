import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
import 'package:banner_app/photo_edit/widgets/color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageShadowPanel extends ConsumerWidget {
  final String? pictureId; // null = base image
  const ImageShadowPanel({super.key, this.pictureId});

  static const List<Color> swatches = [
    Color(0xFFF5DADA),
    Color(0xFFEFB8B8),
    Color(0xFFE3A5A5),
    Color(0xFFB00000),
    Color(0xFF8A0000),
    Color(0xFF6B0000),
    Color(0xFF4A0000),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = pictureId;
    final Color? current = id == null
        ? ref.watch(imageShadowProvider)
        : ref
        .watch(addImageProvider)
        .where((e) => e.id == id)
        .firstOrNull
        ?.shadowColor;

    void set(Color? c) {
      if (id == null) {
        ref.read(imageShadowProvider.notifier).state = c;
      } else {
        ref.read(addImageProvider.notifier).updateImage(
            id,
                (m) => c == null
                ? m.copyWith(clearShadow: true)
                : m.copyWith(shadowColor: c));
      }
    }

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          GestureDetector(
            onTap: () async {
              final Color? picked =
              await showPencilColorDialog(context, current ?? Colors.black);
              if (picked != null) set(picked);
            },
            child: _box(
              child: const Icon(Icons.palette, color: Color(0xFF3F3FBF)),
              selected: false,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => set(null),
            child: _box(selected: current == null),
          ),
          const SizedBox(width: 10),
          for (final c in swatches) ...[
            GestureDetector(
              onTap: () => set(c),
              child: _box(color: c, selected: current == c),
            ),
            const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }

  Widget _box({Widget? child, Color? color, required bool selected}) {
    return Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? const Color(0xFF3F3FBF) : Colors.grey.shade300,
          width: selected ? 2 : 1,
        ),
      ),
      child: Center(child: child),
    );
  }
}

// import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
// import 'package:banner_app/photo_edit/widgets/color_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
//
// class ImageShadowPanel extends ConsumerWidget {
//   const ImageShadowPanel({super.key});
//
//   static const List<Color> swatches = [
//     Color(0xFFF5DADA),
//     Color(0xFFEFB8B8),
//     Color(0xFFE3A5A5),
//     Color(0xFFB00000),
//     Color(0xFF8A0000),
//     Color(0xFF6B0000),
//     Color(0xFF4A0000),
//   ];
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final current = ref.watch(imageShadowProvider);
//     final notifier = ref.read(imageShadowProvider.notifier);
//
//     return Container(
//       height: 64,
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       color: Colors.white,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           GestureDetector(
//             onTap: () async {
//               final Color? picked = await showPencilColorDialog(context,  current ?? Colors.black, );
//
//               if (picked != null) notifier.state = picked;
//             },
//             child: _box(
//               child: const Icon(Icons.palette, color: Color(0xFF3F3FBF)),
//               selected: false,
//             ),
//           ),
//           const SizedBox(width: 10),
//
//           // "no shadow"
//           GestureDetector(
//             onTap: () => notifier.state = null,
//             child: _box(selected: current == null),
//           ),
//           const SizedBox(width: 10),
//
//           for (final c in swatches) ...[
//             GestureDetector(
//               onTap: () => notifier.state = c,
//               child: _box(color: c, selected: current == c),
//             ),
//             const SizedBox(width: 10),
//           ],
//         ],
//       ),
//     );
//   }
//
//   Widget _box({Widget? child, Color? color, required bool selected}) {
//     return Container(
//       width: 40,
//       height: 40,
//       margin: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         color: color ?? Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: selected ? const Color(0xFF3F3FBF) : Colors.grey.shade300,
//           width: selected ? 2 : 1,
//         ),
//       ),
//       child: Center(child: child),
//     );
//   }
// }