import 'dart:io';

import 'package:banner_app/photo_edit/enums/filter_types.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_filter_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageFilterPanel extends ConsumerWidget {
  final String? pictureId; // null = base image
  final String? baseImage; // base image-oda url/path (thumbnail-kku)
  const ImageFilterPanel({super.key, this.pictureId, this.baseImage});

  static const Color _blue = Color(0xFF1A1F9C);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = pictureId;
    final pic = id == null
        ? null
        : ref.watch(addImageProvider).where((e) => e.id == id).firstOrNull;
    if (id != null && pic == null) return const SizedBox.shrink();

    final ImageFilterType current =
    id == null ? ref.watch(imageFilterProvider) : pic!.filter;

    void set(ImageFilterType f) {
      if (id == null) {
        ref.read(imageFilterProvider.notifier).state = f;
      } else {
        ref
            .read(addImageProvider.notifier)
            .updateImage(id, (m) => m.copyWith(filter: f));
      }
    }

    Widget preview() {
      if (pic != null) return Image.file(pic.file, fit: BoxFit.cover);

      final src = baseImage;
      if (src == null || src.isEmpty) return const SizedBox.shrink();

      const err = SizedBox.shrink();
      if (src.startsWith('http')) {
        return Image.network(src,
            fit: BoxFit.cover, errorBuilder: (_, __, ___) => err);
      }
      if (src.startsWith('assets/')) {
        return Image.asset(src,
            fit: BoxFit.cover, errorBuilder: (_, __, ___) => err);
      }
      return Image.file(File(src),
          fit: BoxFit.cover, errorBuilder: (_, __, ___) => err);
    }

    return Container(
      height: 96,
      color: Colors.white,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: ImageFilterType.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final f = ImageFilterType.values[i];
          final selected = f == current;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => set(f),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: selected ? _blue : Colors.grey.shade300,
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: ColorFiltered(
                          colorFilter: ColorFilter.matrix(f.matrix),
                          child: preview(),
                        ),
                      ),
                    ),
                    if (selected)
                      Positioned(
                        top: 3,
                        right: 3,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                              color: _blue, shape: BoxShape.circle),
                          child: const Icon(Icons.check,
                              size: 7, color: Colors.white),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  f.label,
                  style: TextStyle(
                    fontSize: 9,
                    color: selected ? _blue : Colors.black87,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}