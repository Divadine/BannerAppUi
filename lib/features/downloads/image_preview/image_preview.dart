import 'dart:io';

import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/downloads/model/download_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ImagePreview extends StatefulWidget {
  final DownloadFile? photo;
  const ImagePreview({super.key, required this.photo});

  @override
  State<ImagePreview> createState() => _ImagePreviewState();
}

class _ImagePreviewState extends State<ImagePreview> {

  static const _channel = MethodChannel('screen_secure');


  Future<void> _enableScreenshotProtection() async {
    try {
      await _channel.invokeMethod('on');
    } catch (_) {}
  }

  Future<void> _disableScreenshotProtection() async {
    try {
      await _channel.invokeMethod('off');
    } catch (_) {}
  }

  static const double _minScale = 1.0;
  static const double _maxScale = 4.0;
  static const double _step = 0.5;

  final TransformationController _controller = TransformationController();

  double get _scale => _controller.value.getMaxScaleOnAxis();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
    _enableScreenshotProtection();
  }

  @override
  void dispose() {
    _disableScreenshotProtection();
    _controller.dispose();
    super.dispose();
  }

  void _setScale(double target) {
    final newScale = target.clamp(_minScale, _maxScale);
    _controller.value = Matrix4.identity()
      ..scale(newScale);
  }

  void _zoomIn() => _setScale(_scale + _step);

  void _zoomOut() => _setScale(_scale - _step);

  void _fit() => _controller.value = Matrix4.identity();


  @override
  Widget build(BuildContext context) {
    final canZoomOut = _scale > _minScale + 0.01;
    final canZoomIn = _scale < _maxScale - 0.01;
    final isFit = !canZoomOut;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'File Preview',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 20,),
          Expanded(
            child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: InteractiveViewer(
                  transformationController: _controller,
                  minScale: _minScale,
                  maxScale: _maxScale,
                  child: AppCachedNetworkImage(
                    imageUrl: widget.photo!.url,
                    fit: BoxFit.cover,),
                )
            ).pad(30),
          ),

          Container(
            width: double.infinity,
            color: AppColors.white,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.textFieldBorder),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ctrlBtn(Icons.zoom_out, canZoomOut ? _zoomOut : null),
                        _divider(),
                        _ctrlBtn(
                            Icons.fit_screen_outlined, isFit ? null : _fit),
                        _divider(),
                        _ctrlBtn(Icons.zoom_in, canZoomIn ? _zoomIn : null),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  AppText(
                    text: 'Zoom Out · Fit to Screen · Zoom In',
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ctrlBtn(IconData icon, VoidCallback? onTap) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, size: 22),
      color: AppColors.black,
      disabledColor: AppColors.greyText,
    );
  }

  Widget _divider() =>
      Container(width: 1, height: 24, color: AppColors.textFieldBorder);
}
