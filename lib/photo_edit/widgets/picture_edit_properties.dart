import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/photo_edit/enums/image_tab.dart';
import 'package:banner_app/photo_edit/models/add_image_model.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/screens/crop_screen.dart';
import 'package:banner_app/photo_edit/utils/image_color_panel.dart';
import 'package:banner_app/photo_edit/utils/image_edit_properties.dart';
import 'package:banner_app/photo_edit/utils/image_filter_panel.dart';
import 'package:banner_app/photo_edit/utils/image_prespective_panel.dart';
import 'package:banner_app/photo_edit/utils/image_shadow_panel.dart';
import 'package:banner_app/photo_edit/utils/image_stroke_pannel.dart';
import 'package:banner_app/photo_edit/utils/image_transform_panels.dart';
import 'package:banner_app/photo_edit/utils/picture_stroke_pannel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:path_provider/path_provider.dart';

final selectedPictureTabProvider = StateProvider<ImageTab?>((ref) => null);

class PictureEditProperties extends ConsumerWidget {
  final String pictureId;
  const PictureEditProperties({super.key, required this.pictureId});

  Future<void> _crop(
      BuildContext context, WidgetRef ref, AddImageModel pic) async {
    final bytes = await pic.file.readAsBytes();
    if (!context.mounted) return;
    final result = await Navigator.push<Uint8List>(
        context, MaterialPageRoute(builder: (_) => CropScreen(bytes: bytes)));
    if (result == null) return;
    final dir = await getTemporaryDirectory();
    final f =
    File('${dir.path}/pic_${DateTime.now().millisecondsSinceEpoch}.png');
    await f.writeAsBytes(result);
    ref.read(addImageProvider.notifier).replaceFile(pic.id, f);
  }

  Widget _slider(double v, double min, double max, ValueChanged<double> cb) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child:
        Slider(value: v.clamp(min, max), min: min, max: max, onChanged: cb),
      );

  Widget _panel(WidgetRef ref, ImageTab? tab, AddImageModel p) {
    final n = ref.read(addImageProvider.notifier);
    final id = p.id;
    switch (tab) {
      case ImageTab.color:
        return ImageColorPanel(pictureId: id);
      case ImageTab.shadow:
        return ImageShadowPanel(pictureId: id);
      case ImageTab.perspective:
        return ImagePerspectivePanel(pictureId: id);
      // case ImageTab.move:
      //   Widget arrow(IconData i, double dx, double dy) =>
      //       IconButton(icon: Icon(i), onPressed: () => n.nudge(id, dx, dy));
      //   return Row(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       arrow(Icons.arrow_back, -5, 0),
      //       arrow(Icons.arrow_upward, 0, -5),
      //       arrow(Icons.arrow_downward, 0, 5),
      //       arrow(Icons.arrow_forward, 5, 0),
      //     ],
      //   );
      // case ImageTab.size:
      //   return _slider(p.size, 50, 245, (v) => n.reSizeImage(id, v));
      // case ImageTab.rotate:
      //   return _slider(p.rotation, -pi, pi, (v) => n.rotateImage(id, v));
      case ImageTab.stroke:
        return ImageStrokePanel(pictureId: id);
      case ImageTab.filter:
        return ImageFilterPanel(pictureId: id);
      case ImageTab.move:
        return ImageMovePanel(pictureId: id);
      case ImageTab.size:
        return ImageSizePanel(pictureId: id);
      case ImageTab.rotate:
        return ImageRotatePanel(pictureId: id);
      default: // stroke
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matches = ref.watch(addImageProvider).where((e) => e.id == pictureId);
    if (matches.isEmpty) return const SizedBox.shrink();
    final pic = matches.first;
    final current = ref.watch(selectedPictureTabProvider);

    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _panel(ref, current, pic),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: ImageEditProperties.tabs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, i) {
                final (tab, icon, label) = ImageEditProperties.tabs[i];
                final color = current == tab ? Colors.indigo : Colors.black87;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (tab == ImageTab.crop) {
                      _crop(context, ref, pic);
                    } else {
                      ref.read(selectedPictureTabProvider.notifier).state = tab;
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