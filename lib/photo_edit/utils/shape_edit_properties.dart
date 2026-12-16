import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/utils/image_transform_panels.dart';
import 'package:banner_app/photo_edit/widgets/shape_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShapeEditProperties extends ConsumerStatefulWidget {
  const ShapeEditProperties({super.key});

  @override
  ConsumerState<ShapeEditProperties> createState() => _ShapeEditPropertiesState();
}

class _ShapeEditPropertiesState extends ConsumerState<ShapeEditProperties> {
  int selectedTool = 0;

  static const labels = [
    'Color', 'Opacity', 'Move', 'Size', 'Rotate',
    'Shadow', 'Perspective', 'Stroke','Image',
  ];

  Widget _icon(int i, Color c) {
    switch (i) {
      case 0: return AppIconWidget(assetPath: AssetImages.colorPlateIcon, size: 24, color: c);
      case 1: return Icon(Icons.opacity, size: 24, color: c);
      case 2: return AppIconWidget(assetPath: AssetImages.moveIcon, size: 24, color: c);
      case 3: return AppIconWidget(assetPath: AssetImages.resizeIcon, size: 24, color: c);
      case 4: return AppIconWidget(assetPath: AssetImages.rotateIcon, size: 24, color: c);
      case 5: return AppIconWidget(assetPath: AssetImages.shadowIcon, size: 24, color: c);
      case 6: return AppIconWidget(assetPath: AssetImages.perspectiveIcon, size: 24, color: c);
      case 7: return AppIconWidget(assetPath: AssetImages.strokeIcon, size: 24, color: c);
      default: return AppIconWidget(assetPath: AssetImages.gallery, size: 24, color: c);
    }
  }

  Widget _panel() {
    switch (selectedTool) {
      case 0: return const ShapeColorPanel();
      case 1: return const ShapeOpacityPanel();
      case 2: return const ShapeMovePanel();
      case 3: return const ShapeSizePanel();
      case 4: return const ShapeRotatePanel();
      case 5: return const ShapeShadowPanel();
      case 6: return const ShapePerspectivePanel();
      case 7: return const ShapeStrokePanel();
      default: return const ShapeImagePanel();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(selectedShapeProvider) == null) return const SizedBox.shrink();

    return Container(
      color: AppColors.editBg,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          _panel(),
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: labels.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, i) {
                final color = selectedTool == i ? Colors.indigo : Colors.black;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => selectedTool = i),
                  child: Column(
                    children: [
                      _icon(i, color),
                      const SizedBox(height: 4),
                      Text(labels[i], style: TextStyle(fontSize: 12, color: color)),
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