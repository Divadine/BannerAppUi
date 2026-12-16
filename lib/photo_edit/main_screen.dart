import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
import 'package:banner_app/photo_edit/providers/edit_history_provider.dart';
import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
import 'package:banner_app/photo_edit/providers/image_filter_provider.dart';
import 'package:banner_app/photo_edit/providers/image_provider.dart';
import 'package:banner_app/photo_edit/providers/image_stroke_provider.dart';
import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
import 'package:banner_app/photo_edit/providers/layers_provider.dart';
import 'package:banner_app/photo_edit/providers/pencil_provider.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_image_provider.dart';
import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:banner_app/photo_edit/screens/crop_screen.dart';
import 'package:banner_app/photo_edit/screens/pencil_screen.dart';
import 'package:banner_app/photo_edit/utils/base_image_view.dart';
import 'package:banner_app/photo_edit/utils/image_edit_properties.dart';
import 'package:banner_app/photo_edit/utils/shape_edit_properties.dart';
import 'package:banner_app/photo_edit/utils/text_edit_properties.dart';
import 'package:banner_app/photo_edit/widgets/app_bar_widget.dart';
import 'package:banner_app/photo_edit/widgets/image_bottomsheet.dart';
import 'package:banner_app/photo_edit/widgets/layers_canvas.dart';
import 'package:banner_app/photo_edit/widgets/layers_panel.dart';
import 'package:banner_app/photo_edit/widgets/pencil_bottom_widget.dart';
import 'package:banner_app/photo_edit/widgets/picture_edit_properties.dart';
import 'package:banner_app/photo_edit/widgets/qr_bottom_widget.dart';
import 'package:banner_app/photo_edit/widgets/shape_widget.dart';
import 'package:banner_app/photo_edit/widgets/text_bottom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../core/shared_widgets/app_icon_widget.dart';
import 'enums/filter_types.dart';

class MainScreenPhoto extends ConsumerStatefulWidget {
  final BannerModel banner;

  const MainScreenPhoto({super.key, required this.banner});

  @override
  ConsumerState<MainScreenPhoto> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreenPhoto> {
  int? selectedIndex;
  final GlobalKey _canvasKey = GlobalKey();
  Timer? _debounce;
  bool isBottomSheetOpen = false;

  List<String> icons = [
    AssetImages.text,
    AssetImages.shapes,
    AssetImages.qr,
    AssetImages.picture,
    AssetImages.pencil,
  ];
  List<String> names = ["Text", "Shapes", "QR", "Picture", "Pencil"];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(imagProvider.notifier).clearImage();
      ref.read(layerOrderProvider.notifier).state = [];
      ref.read(hiddenLayersProvider.notifier).state = {};
      ref.read(lockedLayersProvider.notifier).state = {};
      ref.read(layersOpenProvider.notifier).state = false;
      ref.read(editHistoryProvider.notifier).push(_snapshot());
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  BaseSnapshot _snapshot() => BaseSnapshot(
    croppedPath: ref.read(imagProvider)?.path,
    transform: ref.read(baseTransformProvider),
    filter: ref.read(imageFilterProvider),
    strokeSize: ref.read(imageStrokeSizeProvider).toDouble(),
    strokeColor: ref.read(imageStrokeColorProvider),
    layers: [
      ref.read(qrProvider),
      ref.read(textProvider),
      ref.read(shapeProvider),
      ref.read(addImageProvider),
      ref.read(pencilProvider),
    ],
    order: ref.read(layerOrderProvider),
    hidden: ref.read(hiddenLayersProvider),
    locked: ref.read(lockedLayersProvider),
  );

  void _schedule() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _flush);
  }

  void _flush() {
    _debounce?.cancel();
    if (!mounted) return;
    ref.read(editHistoryProvider.notifier).push(_snapshot());
  }

  void _apply(BaseSnapshot s) {
    final n = ref.read(imagProvider.notifier);
    s.croppedPath == null ? n.clearImage() : n.setImage(File(s.croppedPath!));

    ref.read(baseTransformProvider.notifier).state = s.transform;
    ref.read(imageFilterProvider.notifier).state = s.filter;
    ref.read(imageStrokeSizeProvider.notifier).state = s.strokeSize;
    ref.read(imageStrokeColorProvider.notifier).state = s.strokeColor;

    ref.read(qrProvider.notifier).restore(s.layers[0]);
    ref.read(textProvider.notifier).restore(s.layers[1]);
    ref.read(shapeProvider.notifier).restore(s.layers[2]);
    ref.read(addImageProvider.notifier).restore(s.layers[3]);
    ref.read(pencilProvider.notifier).restore(s.layers[4]);

    ref.read(selectedQrProvider.notifier).selectedQr(null);
    ref.read(selectedShapeProvider.notifier).selectShape(null);
    ref.read(selectedAddImageProvider.notifier).selectImage(null);
    ref.read(selectedTextProvider.notifier).selectedText(null);

    ref.read(layerOrderProvider.notifier).state = s.order;
    ref.read(hiddenLayersProvider.notifier).state = s.hidden;
    ref.read(lockedLayersProvider.notifier).state = s.locked;
  }

  void _undo() {
    _flush();
    final h = ref.read(editHistoryProvider);
    if (!h.canUndo) return;
    ref.read(editHistoryProvider.notifier).moveTo(h.index - 1);
    _apply(ref.read(editHistoryProvider).current!);
    _debounce?.cancel();
  }

  void _redo() {
    final h = ref.read(editHistoryProvider);
    if (!h.canRedo) return;
    ref.read(editHistoryProvider.notifier).moveTo(h.index + 1);
    _apply(ref.read(editHistoryProvider).current!);
    _debounce?.cancel();
  }

  Future<void> _cropCanvas() async {
    _flush();

    ref.read(selectedQrProvider.notifier).selectedQr(null);
    ref.read(selectedShapeProvider.notifier).selectShape(null);
    ref.read(selectedAddImageProvider.notifier).selectImage(null);
    ref.read(imageSelectedProvider.notifier).select(false);
    ref.read(selectedTextProvider.notifier).selectedText(null);
    setState(() => selectedIndex = null);

    await WidgetsBinding.instance.endOfFrame;
    await Future.delayed(const Duration(milliseconds: 50));
    await WidgetsBinding.instance.endOfFrame;

    final boundary =
    _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;

    final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    if (data == null || !mounted) return;

    final result = await Navigator.push<Uint8List>(
      context,
      MaterialPageRoute(
          builder: (_) => CropScreen(bytes: data.buffer.asUint8List())),
    );

    if (result == null) {
      ref.read(imageSelectedProvider.notifier).select(true);
      return;
    }

    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(result);
    if (!mounted) return;

    ref.read(imagProvider.notifier).setImage(file);

    ref.read(baseTransformProvider.notifier).state = const BaseTransform();
    ref.read(imageFilterProvider.notifier).state = ImageFilterType.none;
    ref.read(imageStrokeSizeProvider.notifier).state = 0;
    ref.read(imageColorProvider.notifier).state = null;
    ref.read(imageShadowProvider.notifier).state = null;
    ref.read(imagePerspectiveXProvider.notifier).state = 0;
    ref.read(imagePerspectiveYProvider.notifier).state = 0;

    ref.read(qrProvider.notifier).clear();
    ref.read(textProvider.notifier).clear();
    ref.read(shapeProvider.notifier).clear();
    ref.read(addImageProvider.notifier).clear();
    ref.read(pencilProvider.notifier).clear();
    ref.read(layerOrderProvider.notifier).state = [];
    ref.read(hiddenLayersProvider.notifier).state = {};
    ref.read(lockedLayersProvider.notifier).state = {};

    ref.read(imageSelectedProvider.notifier).select(true);

    _debounce?.cancel();
    ref.read(editHistoryProvider.notifier).push(_snapshot());
  }

  Future<Uint8List?> _captureCanvas() async {
    ref.read(selectedQrProvider.notifier).selectedQr(null);
    ref.read(selectedShapeProvider.notifier).selectShape(null);
    ref.read(selectedAddImageProvider.notifier).selectImage(null);
    ref.read(imageSelectedProvider.notifier).select(false);
    ref.read(selectedTextProvider.notifier).selectedText(null);

    setState(() => selectedIndex = null);

    await WidgetsBinding.instance.endOfFrame;

    final boundary =
    _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;

    if (boundary.debugNeedsPaint) {
      await Future.delayed(const Duration(milliseconds: 20));
      await WidgetsBinding.instance.endOfFrame;
    }

    final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List();
  }

  Future<void> _goToOrder() async {
    final bytes = await _captureCanvas();
    if (bytes == null || !mounted) return;

    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes);

    if (!mounted) return;
    final edited = widget.banner.copyWith(editedImagePath: file.path);

    AppRoutes.pushNamed(AppRoutes.firstFormScreen, arguments: edited);
  }

  Future<void> openQrBottomSheet() async {
    if (isBottomSheetOpen) return;
    isBottomSheetOpen = true;

    try {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.pureWhite,
        showDragHandle: true,
        builder: (context) => const QrBottomWidget(),
      );
    } finally {
      isBottomSheetOpen = false;
      if (mounted) setState(() => selectedIndex = null);
    }
  }

  Future<void> _openSheet(Widget child, {bool safeArea = false}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: safeArea,
      builder: (_) => child,
    );
  }

  Widget _buildPanel() {
    void close() => setState(() => selectedIndex = null);
    switch (selectedIndex) {
      case 1:
        if (ref.watch(selectedShapeProvider) != null) {
          return const SizedBox.shrink();
        }
        return ShapeWidget(onClose: close);
      case 4:
        return PencilBottomWidget(onClose: close);
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageSelected = ref.watch(imageSelectedProvider);
    final textSelected = ref.watch(selectedTextProvider) != null;
    final shapeSelected = ref.watch(selectedShapeProvider) != null;
    final selectedPicId = ref.watch(selectedAddImageProvider);
    final pictureSelected = selectedPicId != null;
    final strokeColor = ref.watch(imageStrokeColorProvider);
    final strokeSize = ref.watch(imageStrokeSizeProvider);
    final filter = ref.watch(imageFilterProvider);
    final t = ref.watch(baseTransformProvider);
    final croppedFile = ref.watch(imagProvider);
    final baseImagePath = croppedFile?.path ?? widget.banner.imageUrl;

    final inlinePanelOpen = selectedIndex == 1 || selectedIndex == 4;

    final showImageProps = imageSelected &&
        !textSelected &&
        !shapeSelected &&
        !pictureSelected &&
        !inlinePanelOpen;
    final showPictureProps =
        pictureSelected && !textSelected && !shapeSelected && !inlinePanelOpen;
    final showShapeProps = shapeSelected && !textSelected && !pictureSelected;

    ref.listen(selectedTextProvider, (prev, next) {
      if (next != null) ref.read(imageSelectedProvider.notifier).select(false);
    });

    final history = ref.watch(editHistoryProvider);

    ref.listen(baseTransformProvider, (_, __) => _schedule());
    ref.listen(imageFilterProvider, (_, __) => _schedule());
    ref.listen(imageStrokeSizeProvider, (_, __) => _schedule());
    ref.listen(imageStrokeColorProvider, (_, __) => _schedule());
    ref.listen(imagProvider, (_, __) => _schedule());
    ref.listen(qrProvider, (_, __) => _schedule());
    ref.listen(textProvider, (_, __) => _schedule());
    ref.listen(shapeProvider, (_, __) => _schedule());
    ref.listen(addImageProvider, (_, __) => _schedule());
    ref.listen(pencilProvider, (_, __) => _schedule());
    ref.listen(layerOrderProvider, (_, __) => _schedule());
    ref.listen(hiddenLayersProvider, (_, __) => _schedule());
    ref.listen(lockedLayersProvider, (_, __) => _schedule());

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBarWidget(
        onOrder: _goToOrder,
        onUndo: history.canUndo ? _undo : null,
        onRedo: history.canRedo ? _redo : null,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        final wasSelected = ref.read(imageSelectedProvider);

                        ref.read(selectedQrProvider.notifier).selectedQr(null);
                        ref.read(selectedShapeProvider.notifier).selectShape(null);
                        ref.read(selectedAddImageProvider.notifier).selectImage(null);
                        ref.read(selectedTextProvider.notifier).selectedText(null);

                        ref
                            .read(imageSelectedProvider.notifier)
                            .select(!wasSelected);

                        if (wasSelected) {
                          ref.read(selectedImageTabProvider.notifier).state = null;
                        }
                      },
                      child: RepaintBoundary(
                        key: _canvasKey,
                        child: SizedBox(
                          width: 350,
                          height: 500,
                          child: ClipRect(
                            child: Stack(
                              children: [
                                // base image
                                Positioned.fill(
                                  child: Transform.translate(
                                    offset: Offset(t.dx, t.dy),
                                    child: Transform(
                                      alignment: Alignment.center,
                                      transform: Matrix4.identity()
                                        ..rotateZ(t.rotation)
                                        ..scale(
                                          t.scale * (t.flipH ? -1.0 : 1.0),
                                          t.scale * (t.flipV ? -1.0 : 1.0),
                                          1.0,
                                        ),
                                      child: ColorFiltered(
                                        colorFilter:
                                        ColorFilter.matrix(filter.matrix),
                                        child: BaseImageView(
                                          image: baseImagePath,
                                          fit: croppedFile == null
                                              ? BoxFit.cover
                                              : BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                if (strokeSize > 0)
                                  Positioned.fill(
                                    child: IgnorePointer(
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: strokeColor,
                                            width: strokeSize / 100 * 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                // text, shapes, pictures, QR (hide / lock / order)
                                const Positioned.fill(child: LayersCanvas()),

                                PencilLayerView(enabled: selectedIndex == 4),

                                if (imageSelected && !textSelected)
                                  Positioned.fill(
                                    child: IgnorePointer(
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: AppColors.white,
                                              width: 1.5),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                if (showPictureProps)
                  PictureEditProperties(pictureId: selectedPicId!),
                if (showImageProps)
                  ImageEditProperties(
                      onCrop: _cropCanvas, image: baseImagePath),
                if (showShapeProps) const ShapeEditProperties(),
                const TextEditProperties(),

                _buildPanel(),
              ],
            ),
          ),

          if (ref.watch(layersOpenProvider))
            const Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: 140,
              child: LayersPanel(),
            ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 65,
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          border: Border(
            top: BorderSide(color: AppColors.textFieldBorder, width: 1.5),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(icons.length, (index) {
            final isSelected = selectedIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() => selectedIndex = index);
                switch (index) {
                  case 0:
                    _openSheet(const TextBottomWidget());
                    break;
                  case 2:
                    openQrBottomSheet();
                    break;
                  case 3:
                    _openSheet(const ImageBottomSheet(), safeArea: true);
                    break;
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  spacing: 5,
                  children: [
                    AppIconWidget(
                      assetPath: icons[index],
                      color: isSelected
                          ? AppColors.primaryButton
                          : AppColors.black,
                      size: 24,
                    ),
                    Text(
                      names[index],
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.primaryButton
                            : AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}




// import 'dart:async';
// import 'dart:io';
// import 'dart:typed_data';
// import 'dart:ui' as ui;
// import 'package:banner_app/core/images/asset_images.dart';
// import 'package:banner_app/core/routes/app_routes.dart';
// import 'package:banner_app/core/themes/app_colors.dart';
// import 'package:banner_app/features/home/models/banner_model.dart';
// import 'package:banner_app/photo_edit/providers/add_image_provider.dart';
// import 'package:banner_app/photo_edit/providers/edit_history_provider.dart';
// import 'package:banner_app/photo_edit/providers/image_effects_provider.dart';
// import 'package:banner_app/photo_edit/providers/image_filter_provider.dart';
// import 'package:banner_app/photo_edit/providers/image_provider.dart';
// import 'package:banner_app/photo_edit/providers/image_stroke_provider.dart';
// import 'package:banner_app/photo_edit/providers/image_transform_provider.dart';
// import 'package:banner_app/photo_edit/providers/layers_provider.dart';
// import 'package:banner_app/photo_edit/providers/pencil_provider.dart';
// import 'package:banner_app/photo_edit/providers/qr_provider.dart';
// import 'package:banner_app/photo_edit/providers/selected_image_provider.dart';
// import 'package:banner_app/photo_edit/providers/selected_shape_provider.dart';
// import 'package:banner_app/photo_edit/providers/shape_provider.dart';
// import 'package:banner_app/photo_edit/providers/text_provider.dart';
// import 'package:banner_app/photo_edit/screens/crop_screen.dart';
// import 'package:banner_app/photo_edit/screens/pencil_screen.dart';
// import 'package:banner_app/photo_edit/screens/picture_screen.dart';
// import 'package:banner_app/photo_edit/screens/qr_screen.dart';
// import 'package:banner_app/photo_edit/screens/shapes_screen.dart';
// import 'package:banner_app/photo_edit/screens/text_layer_view.dart';
// import 'package:banner_app/photo_edit/utils/base_image_view.dart';
// import 'package:banner_app/photo_edit/utils/image_edit_properties.dart';
// import 'package:banner_app/photo_edit/utils/shape_edit_properties.dart';
// import 'package:banner_app/photo_edit/utils/text_edit_properties.dart';
// import 'package:banner_app/photo_edit/widgets/app_bar_widget.dart';
// import 'package:banner_app/photo_edit/widgets/image_bottomsheet.dart';
// import 'package:banner_app/photo_edit/widgets/pencil_bottom_widget.dart';
// import 'package:banner_app/photo_edit/widgets/picture_edit_properties.dart';
// import 'package:banner_app/photo_edit/widgets/qr_bottom_widget.dart';
// import 'package:banner_app/photo_edit/widgets/shape_widget.dart';
// import 'package:banner_app/photo_edit/widgets/text_bottom_widget.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:path_provider/path_provider.dart';
//
// import '../core/shared_widgets/app_icon_widget.dart';
// import 'enums/filter_types.dart';
//
//
// class MainScreenPhoto extends ConsumerStatefulWidget {
//   final BannerModel banner;
//
//   const MainScreenPhoto({super.key, required this.banner,});
//
//   @override
//   ConsumerState<MainScreenPhoto> createState() => _MainScreenState();
// }
//
// class _MainScreenState extends ConsumerState<MainScreenPhoto> {
//   int? selectedIndex;
//   final GlobalKey _canvasKey = GlobalKey();
//
//   // Future<void> _saveCanvas() async {
//   //   // if (ref.read(imagProvider) == null) return;
//   //   ref.read(selectedQrProvider.notifier).selectedQr(null);
//   //   ref.read(selectedShapeProvider.notifier).selectShape(null);
//   //   ref.read(selectedAddImageProvider.notifier).selectImage(null);
//   //   ref.read(imageSelectedProvider.notifier).select(false);
//   //   ref.read(selectedTextProvider.notifier).selectedText(null);
//   //
//   //   setState(() => selectedIndex = null);
//   //
//   //   await WidgetsBinding.instance.endOfFrame;
//   //
//   //   final boundary =_canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
//   //
//   //   if (boundary == null) return;
//   //
//   //   final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
//   //   final data = await img.toByteData(format: ui.ImageByteFormat.png);
//   //   if (data == null) return;
//   //
//   //   final bytes = data.buffer.asUint8List();
//   //   // final path = await ImageRepository().saveImage(bytes);
//   //
//   //   print('path saved: $path');
//   //   if (!mounted) return;
//   //   ScaffoldMessenger.of(context).showSnackBar(
//   //     SnackBar(content: Text(path != null ? 'Saved: $path' : 'Save failed')),
//   //   );
//   // }
//
//   Future<void> _cropCanvas() async {
//     _flush();
//     // final oldTransform = ref.read(baseTransformProvider);
//     // final oldStroke = ref.read(imageStrokeSizeProvider);
//     //
//     // ref.read(selectedQrProvider.notifier).selectedQr(null);
//     // ref.read(selectedShapeProvider.notifier).selectShape(null);
//     // ref.read(selectedAddImageProvider.notifier).selectImage(null);
//     // ref.read(imageSelectedProvider.notifier).select(false);
//     // ref.read(selectedTextProvider.notifier).selectedText(null);
//     // ref.read(imageStrokeSizeProvider.notifier).state = 0;
//     //
//     // ref.read(baseTransformProvider.notifier).state = const BaseTransform();
//
//
//
//
//     await WidgetsBinding.instance.endOfFrame;
//
//
//     final boundary =
//     _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
//     if (boundary == null) return;
//
//     final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
//     final data = await img.toByteData(format: ui.ImageByteFormat.png);
//     if (data == null || !mounted) return;
//     final bytes = data.buffer.asUint8List();
//
//     final result = await Navigator.push<Uint8List>(
//       context,
//       MaterialPageRoute(builder: (_) => CropScreen(bytes: bytes)),
//     );
//
//     if (result == null) {
//       // ref.read(baseTransformProvider.notifier).state = oldTransform;
//       // ref.read(imageStrokeSizeProvider.notifier).state = oldStroke;
//       ref.read(imageSelectedProvider.notifier).select(true);
//       return;
//     }
//
//     final dir = await getTemporaryDirectory();
//     final file = File(
//         '${dir.path}/crop_${DateTime.now().millisecondsSinceEpoch}.png');
//     await file.writeAsBytes(result);
//
//
//      ref.read(imagProvider.notifier).setImage(file);
//
//
//     ref.read(imageColorProvider.notifier).state = null;
//     ref.read(imageShadowProvider.notifier).state = null;
//     ref.read(imagePerspectiveXProvider.notifier).state = 0;
//     ref.read(imagePerspectiveYProvider.notifier).state = 0;
//     ref.read(imageFilterProvider.notifier).state = ImageFilterType.none;
//     ref.read(qrProvider.notifier).clear();
//     ref.read(textProvider.notifier).clear();
//     ref.read(shapeProvider.notifier).clear();
//     ref.read(addImageProvider.notifier).clear();
//     ref.read(pencilProvider.notifier).clear();
//     ref.read(layerOrderProvider.notifier).state = [];
//     ref.read(hiddenLayersProvider.notifier).state = {};
//     ref.read(lockedLayersProvider.notifier).state = {};
//     ref.read(imageSelectedProvider.notifier).select(true);
//
//     _debounce?.cancel();
//     ref.read(editHistoryProvider.notifier).push(_snapshot());
//   }
//
//   Future<Uint8List?> _captureCanvas() async {
//     ref.read(selectedQrProvider.notifier).selectedQr(null);
//     ref.read(selectedShapeProvider.notifier).selectShape(null);
//     ref.read(selectedAddImageProvider.notifier).selectImage(null);
//     ref.read(imageSelectedProvider.notifier).select(false);
//     ref.read(selectedTextProvider.notifier).selectedText(null);
//
//     setState(() => selectedIndex = null);
//
//     await WidgetsBinding.instance.endOfFrame;
//
//     final boundary =  _canvasKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
//
//     if (boundary == null) return null;
//
//     if (boundary.debugNeedsPaint) {
//       await Future.delayed(const Duration(milliseconds: 20));
//       await WidgetsBinding.instance.endOfFrame;
//     }
//
//     final ui.Image img = await boundary.toImage(pixelRatio: 3.0);
//     final data = await img.toByteData(format: ui.ImageByteFormat.png);
//     return data?.buffer.asUint8List();
//   }
//
//   Future<void> _goToOrder() async {
//     final bytes = await _captureCanvas();
//     if (bytes == null || !mounted) return;
//
//     final dir = await getTemporaryDirectory();
//     final file = File(
//         '${dir.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png');
//     await file.writeAsBytes(bytes);
//
//     if (!mounted) return;
//     final edited = widget.banner.copyWith(editedImagePath: file.path);
//
//
//     AppRoutes.pushNamed(AppRoutes.firstFormScreen, arguments: edited);
//   }
//
//   bool isBottomSheetOpen = false;
//
//   Future<void> openQrBottomSheet() async {
//     if (isBottomSheetOpen) return;
//
//     isBottomSheetOpen = true;
//
//     try {
//       await showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         useSafeArea: true,
//         backgroundColor: AppColors.pureWhite,
//         showDragHandle: true,
//         builder: (context) => const QrBottomWidget(),
//       );
//     } finally {
//       isBottomSheetOpen = false;
//
//       if (mounted) {
//         setState(() {
//           selectedIndex = null;
//         });
//       }
//     }
//   }
//   List<String> icons = [
//     AssetImages.text,
//     AssetImages.shapes,
//     AssetImages.qr,
//     AssetImages.picture,
//     AssetImages.pencil,
//   ];
//   List<String> names = ["Text", "Shapes", "QR", "Picture", "Pencil"];
//   Future<void> _openSheet(Widget child, {bool safeArea = false}) async {
//     await showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: safeArea,
//       builder: (_) => child,
//     );
//   }
//
//   Widget _buildPanel() {
//     void close() => setState(() => selectedIndex = null);
//     switch (selectedIndex) {
//       case 1:
//         if (ref.watch(selectedShapeProvider) != null) return const SizedBox.shrink();
//         return ShapeWidget(onClose: close);
//       case 4:
//         return PencilBottomWidget(onClose: close);
//       default:
//         return const SizedBox.shrink();
//     }
//   }
//
//
//   void _apply(BaseSnapshot s) {
//     final n = ref.read(imagProvider.notifier);
//     s.croppedPath == null ? n.clearImage() : n.setImage(File(s.croppedPath!));
//
//     ref.read(baseTransformProvider.notifier).state = s.transform;
//     ref.read(imageFilterProvider.notifier).state = s.filter;
//     ref.read(imageStrokeSizeProvider.notifier).state = s.strokeSize;
//     ref.read(imageStrokeColorProvider.notifier).state = s.strokeColor;
//
//     ref.read(qrProvider.notifier).restore(s.layers[0]);
//     ref.read(textProvider.notifier).restore(s.layers[1]);
//     ref.read(shapeProvider.notifier).restore(s.layers[2]);
//     ref.read(addImageProvider.notifier).restore(s.layers[3]);
//     ref.read(pencilProvider.notifier).restore(s.layers[4]);
//
//     ref.read(selectedQrProvider.notifier).selectedQr(null);
//     ref.read(selectedShapeProvider.notifier).selectShape(null);
//     ref.read(selectedAddImageProvider.notifier).selectImage(null);
//     ref.read(selectedTextProvider.notifier).selectedText(null);
//
//     ref.read(layerOrderProvider.notifier).state = s.order;
//     ref.read(hiddenLayersProvider.notifier).state = s.hidden;
//     ref.read(lockedLayersProvider.notifier).state = s.locked;
//   }
//
//   Timer? _debounce;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!mounted) return;
//       ref.read(imagProvider.notifier).clearImage();
//       ref.read(layerOrderProvider.notifier).state = [];
//       ref.read(hiddenLayersProvider.notifier).state = {};
//       ref.read(lockedLayersProvider.notifier).state = {};
//       ref.read(layersOpenProvider.notifier).state = false;
//       ref.read(editHistoryProvider.notifier).push(_snapshot());
//     });
//   }
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     super.dispose();
//   }
//
//   BaseSnapshot _snapshot() => BaseSnapshot(
//     croppedPath: ref.read(imagProvider)?.path,
//     transform: ref.read(baseTransformProvider),
//     filter: ref.read(imageFilterProvider),
//     strokeSize: ref.read(imageStrokeSizeProvider).toDouble(),
//     strokeColor: ref.read(imageStrokeColorProvider),
//     layers: [
//       ref.read(qrProvider),
//       ref.read(textProvider),
//       ref.read(shapeProvider),
//       ref.read(addImageProvider),
//       ref.read(pencilProvider),
//     ],
//     order: ref.read(layerOrderProvider),
//     hidden: ref.read(hiddenLayersProvider),
//     locked: ref.read(lockedLayersProvider),
//   );
//
//   /// Slider drags fire many changes, so record one step 400ms after the last change.
//   void _schedule() {
//     _debounce?.cancel();
//     _debounce = Timer(const Duration(milliseconds: 400), _flush);
//   }
//
//   void _flush() {
//     _debounce?.cancel();
//     if (!mounted) return;
//     ref.read(editHistoryProvider.notifier).push(_snapshot());
//   }
//
//   void _undo() {
//     _flush(); // record any pending change first
//     final h = ref.read(editHistoryProvider);
//     if (!h.canUndo) return;
//     ref.read(editHistoryProvider.notifier).moveTo(h.index - 1);
//     _apply(ref.read(editHistoryProvider).current!);
//     _debounce?.cancel(); // undo itself must not create a new step
//   }
//
//   void _redo() {
//     final h = ref.read(editHistoryProvider);
//     if (!h.canRedo) return;
//     ref.read(editHistoryProvider.notifier).moveTo(h.index + 1);
//     _apply(ref.read(editHistoryProvider).current!);
//     _debounce?.cancel();
//   }
//   @override
//   Widget build(BuildContext context) {
//     // final image = ref.watch(imagProvider);
//     final imageSelected = ref.watch(imageSelectedProvider);
//     final textSelected = ref.watch(selectedTextProvider) != null;
//     final shapeSelected = ref.watch(selectedShapeProvider) != null;
//     final selectedPicId = ref.watch(selectedAddImageProvider);
//     final pictureSelected = selectedPicId != null;
//     final strokeColor = ref.watch(imageStrokeColorProvider);
//     final strokeSize = ref.watch(imageStrokeSizeProvider);
//     final filter = ref.watch(imageFilterProvider);
//     final t = ref.watch(baseTransformProvider);
//     final croppedFile = ref.watch(imagProvider);
//     final baseImagePath = croppedFile?.path ?? widget.banner.imageUrl;
//
//     final inlinePanelOpen = selectedIndex == 1 || selectedIndex == 4;
//
//     final showImageProps = imageSelected && !textSelected && !shapeSelected &&  !pictureSelected && !inlinePanelOpen;
//     final showPictureProps =pictureSelected && !textSelected && !shapeSelected && !inlinePanelOpen;
//     final showShapeProps = shapeSelected && !textSelected && !pictureSelected;
//     ref.listen(selectedTextProvider, (prev, next) {
//       if (next != null) ref.read(imageSelectedProvider.notifier).select(false);
//     });
//     final history = ref.watch(editHistoryProvider);
//
//     ref.listen(baseTransformProvider, (_, __) => _schedule());
//     ref.listen(imageFilterProvider, (_, __) => _schedule());
//     ref.listen(imageStrokeSizeProvider, (_, __) => _schedule());
//     ref.listen(imageStrokeColorProvider, (_, __) => _schedule());
//     ref.listen(imagProvider, (_, __) => _schedule());
//     ref.listen(qrProvider, (_, __) => _schedule());
//     ref.listen(textProvider, (_, __) => _schedule());
//     ref.listen(shapeProvider, (_, __) => _schedule());
//     ref.listen(addImageProvider, (_, __) => _schedule());
//     ref.listen(pencilProvider, (_, __) => _schedule());
//
//     ref.listen(layerOrderProvider, (_, __) => _schedule());
//     ref.listen(hiddenLayersProvider, (_, __) => _schedule());
//     ref.listen(lockedLayersProvider, (_, __) => _schedule());
//     return Scaffold(
//       backgroundColor: AppColors.bg,
//       appBar: AppBarWidget(
//         onOrder: _goToOrder,
//         onUndo: history.canUndo ? _undo : null,
//         onRedo: history.canRedo ? _redo : null,
//       ),
//
//       body: Column(
//         children: [
//           Expanded(
//             child: Center(
//               child:
//                    GestureDetector(
//                       behavior: HitTestBehavior.opaque,
//                       onTap: () {
//                         final wasSelected = ref.read(imageSelectedProvider);
//
//                         ref.read(selectedQrProvider.notifier).selectedQr(null);
//                         ref.read(selectedShapeProvider.notifier).selectShape(null);
//                         ref.read(selectedAddImageProvider.notifier).selectImage(null);
//                         ref.read(selectedTextProvider.notifier).selectedText(null);
//
//                         // select-la irundha deselect, illana select
//                         ref.read(imageSelectedProvider.notifier).select(!wasSelected);
//
//                         // hide aagum pothu last open panel-um reset
//                         if (wasSelected) {
//                           ref.read(selectedImageTabProvider.notifier).state = null;
//                         }
//                       },
//
//                       child: RepaintBoundary(
//
//                         key: _canvasKey,
//                         child: SizedBox(
//                           width: 350,
//                           height: 500,
//                           child: ClipRect(
//                             child: Stack(
//                               children: [
//                                 Positioned.fill(
//                                   child: Transform.translate(
//                                     offset: Offset(t.dx, t.dy),
//                                     child: Transform(
//                                       alignment: Alignment.center,
//                                       transform: Matrix4.identity()
//                                         ..rotateZ(t.rotation)
//                                         ..scale(
//                                           t.scale * (t.flipH ? -1.0 : 1.0),
//                                           t.scale * (t.flipV ? -1.0 : 1.0),
//                                           1.0,
//                                         ),
//                                       child: ColorFiltered(
//                                         colorFilter: ColorFilter.matrix(filter.matrix),
//                                         child: BaseImageView(
//                                             image:baseImagePath,
//                                           fit: croppedFile == null ? BoxFit.cover : BoxFit.contain,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//
//                                 if (strokeSize > 0)
//                                   Positioned.fill(
//                                     child: IgnorePointer(
//                                       child: DecoratedBox(
//                                         decoration: BoxDecoration(
//                                           border: Border.all(
//                                             color: strokeColor,
//                                             width: strokeSize / 100 * 20, // 100% = 20px
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//
//
//                                 const QrLayerView(),
//
//                                 const PictureLayerView(),
//                                 const ShapeLayerView(),
//                                 PencilLayerView(enabled: selectedIndex == 4),
//                                  Positioned.fill(child: TextLayersView()),
//                                 if (imageSelected && !textSelected)
//                                   Positioned.fill(
//                                     child: IgnorePointer(
//                                       child: DecoratedBox(
//                                         decoration: BoxDecoration(
//                                           border: Border.all(color: AppColors.white, width: 1.5),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//             ),
//           ),
//
//           if (showPictureProps) PictureEditProperties(pictureId: selectedPicId!),
//           if (showImageProps) ImageEditProperties(onCrop: _cropCanvas, image: widget.banner.imageUrl),
//           if (showShapeProps) const ShapeEditProperties(),
//            TextEditProperties(),
//
//           _buildPanel(),
//         ],
//       ),
//
//       bottomNavigationBar: Container(
//
//         height: 65,
//         decoration: BoxDecoration(
//             color: AppColors.pureWhite,
//             border: Border(top: BorderSide(color: AppColors.textFieldBorder,width: 1.5))),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: List.generate(icons.length, (index) {
//             final isSelected = selectedIndex == index;
//             return GestureDetector(
//                 onTap: () {
//                   setState(() => selectedIndex = index);
//                   switch (index) {
//                     case 0:
//                       _openSheet(const TextBottomWidget());
//                       break;
//                     case 2:
//                       openQrBottomSheet();
//                       break;
//                     case 3:
//                       _openSheet(const ImageBottomSheet(), safeArea: true);
//                       break;
//                   }
//                 },
//
//               behavior: HitTestBehavior.opaque,
//               child: SizedBox(
//                 child: Padding(
//                   padding: const EdgeInsets.all(5),
//                   child: Column(
//                     spacing: 5,
//                     children: [
//                       AppIconWidget(
//                         assetPath: icons[index],
//                         color: isSelected ? AppColors.primaryButton : AppColors.black,
//                         size: 24,
//                       ),
//                       Text(
//                         names[index],
//                         style: TextStyle(
//                           color: isSelected ? AppColors.primaryButton : AppColors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
