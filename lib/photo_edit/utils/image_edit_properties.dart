import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/photo_edit/enums/image_tab.dart';
import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
import 'package:banner_app/photo_edit/providers/image_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_image_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/screens/crop_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';


import 'image_color_panel.dart';
import 'image_filter_panel.dart';
import 'image_prespective_panel.dart';
import 'image_shadow_panel.dart';
import 'image_stroke_pannel.dart';
import 'image_transform_panels.dart';

class ImageEditProperties extends ConsumerWidget {
  final VoidCallback onCrop;
  final String? image;
   ImageEditProperties({super.key, required this.onCrop, this.image});

  static const List<(ImageTab, String, String)> tabs = [
    (ImageTab.crop, AssetImages.crop, 'Crop'),
    (ImageTab.filter, AssetImages.filters, 'Filters'),
    (ImageTab.shadow, AssetImages.shadow, 'Shadow'),
    (ImageTab.perspective, AssetImages.prespective, 'Perspective'),
    (ImageTab.stroke, AssetImages.stroke, 'Stroke'),
    (ImageTab.color, AssetImages.colorPlateIcon, 'Color'),
    (ImageTab.move, AssetImages.move, 'Move'),
    (ImageTab.rotate, AssetImages.rotate, 'Rotate'),
    (ImageTab.size, AssetImages.size, 'Size'),
  ];


  // Future<void> _crop(BuildContext context, WidgetRef ref, File image) async {
  //   final bytes = await image.readAsBytes();
  //   if (!context.mounted) return;
  //
  //   final result = await Navigator.push<Uint8List>(
  //     context,
  //     MaterialPageRoute(builder: (_) => CropScreen(bytes: bytes)),
  //   );
  //   if (result == null) return;
  //
  //   final dir = await getTemporaryDirectory();
  //   final file = File(
  //       '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.png');
  //   await file.writeAsBytes(result);
  //
  //   ref.read(imagProvider.notifier).setImage(file);
  // }

   // Ippo screen-la theriyura image-ah bytes-aa tharum
   Future<Uint8List> _currentBytes(WidgetRef ref, File image) async {
     final hasEffects = ref.read(imageColorProvider) != null ||
         ref.read(imageShadowProvider) != null ||
         ref.read(imagePerspectiveXProvider) != 0 ||
         ref.read(imagePerspectiveYProvider) != 0;

     // effects illa -> original file, full quality
     if (!hasEffects) return image.readAsBytes();

     final boundary = ref
         .read(baseImageKeyProvider)
         .currentContext
         ?.findRenderObject() as RenderRepaintBoundary?;
     if (boundary == null) return image.readAsBytes();

     final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
     final data = await img.toByteData(format: ui.ImageByteFormat.png);
     if (data == null) return image.readAsBytes();
     return data.buffer.asUint8List();
   }

   Future<void> _crop(BuildContext context, WidgetRef ref, File image) async {
     final bytes = await _currentBytes(ref, image);
     if (!context.mounted) return;

     final result = await Navigator.push<Uint8List>(
       context,
       MaterialPageRoute(builder: (_) => CropScreen(bytes: bytes)),
     );
     if (result == null) return;

     final dir = await getTemporaryDirectory();
     final file = File(
         '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.png');
     await file.writeAsBytes(result);

     //ref.read(imagProvider.notifier).setImage(file);

     // effects ippo image-kulla bake aayiduchu, reset pannanum
     ref.read(imageColorProvider.notifier).state = null;
     ref.read(imageShadowProvider.notifier).state = null;
     ref.read(imagePerspectiveXProvider.notifier).state = 0;
     ref.read(imagePerspectiveYProvider.notifier).state = 0;
   }

  Widget _panel(ImageTab? tab) {
    switch (tab) {
      case ImageTab.shadow:
        return const ImageShadowPanel();
      case ImageTab.perspective:
        return const ImagePerspectivePanel();

      case ImageTab.color:
        return const ImageColorPanel();

      case ImageTab.stroke:
        return const ImageStrokePanel();
      case ImageTab.filter:
        return ImageFilterPanel(baseImage: image);
      case ImageTab.move:
        return const ImageMovePanel();
      case ImageTab.size:
        return const ImageSizePanel();
      case ImageTab.rotate:
        return const ImageRotatePanel();
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(imagProvider);
    final imageSelected = ref.watch(imageSelectedProvider);
    final textSelected = ref.watch(selectedTextProvider) != null;
    final currentTab = ref.watch(selectedImageTabProvider);

    if ( !imageSelected || textSelected) {
      return const SizedBox.shrink();
    }

    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _panel(currentTab),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, i) {
                final (tab, icon, label) = tabs[i];
                final color =
                currentTab == tab ? Colors.indigo : Colors.black87;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (tab == ImageTab.crop) {
                      onCrop();

                    } else {
                      ref.read(selectedImageTabProvider.notifier).state = tab;
                    }
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppIconWidget(assetPath: icon, color: color, size: 24),
                      const SizedBox(height: 4),
                      Text(label,
                          style: TextStyle(fontSize: 12, color: color)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}