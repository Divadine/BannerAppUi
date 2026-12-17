import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/services/app_preferences.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppDialogue {
  static Future<bool> showPopup({
    required BuildContext context,
    required Widget content,
    bool showCloseIcon = false,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.all(15),
    EdgeInsets? insetPadding,
    Color backgroundColor = AppColors.white,
    double radius = 12,
    BorderSide borderSides = BorderSide.none,
    Color? color
  }) async {
    final result = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: insetPadding,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: borderSides,
          ),
          content: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: contentPadding,
                child: content,
              ),
              if (showCloseIcon)
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: AppIconWidget(
                      assetPath: AssetImages.close,
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
    return result == true;
  }

  static Future<T?> showValuePopup<T>({
    required BuildContext context,
    required Widget content,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.all(15),
    EdgeInsets? insetPadding,
    Color backgroundColor = AppColors.white,
    double radius = 12,
    BorderSide borderSides = BorderSide.none,
  }) async {
    return showDialog<T>(
      context: context,
      builder: (context) {
        return AlertDialog(
          contentPadding: contentPadding,
          insetPadding: insetPadding,
          content: content,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: borderSides,
          ),
        );
      },
    );
  }
}

class AppSnackBar {
  static void show({
    required BuildContext context,
    required String message,
    IconData icon = Icons.info_outline,
    Color backgroundColor = AppColors.greyText,
    Color textColor = AppColors.black,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 6,
          duration: duration,
          backgroundColor: backgroundColor,
          content: Row(
            children: [
              Icon(icon, color: textColor),
              const SizedBox(width: 10),
              Expanded(
                child: AppText(text: message, color: textColor),
              ),
            ],
          ),
        ),
      );
  }
}


class Logout extends ConsumerStatefulWidget {

  const Logout({super.key});

  @override
  ConsumerState<Logout> createState() => _LogoutState();

}

class _LogoutState extends ConsumerState<Logout> {

  @override
  Widget build(BuildContext context){
    return Column(
      spacing: 15,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconWidget(assetPath: AssetImages.logoutImage),
        AppText(
            text: 'Are you sure you want to log out of your account?',textAlign: TextAlign.center,
          fontWeight: FontWeight.w400,fontSize: 14,
        ),

        AppButton(
            title: 'Yes,Logout',
            onTap: (){
              AppRoutes.pop();
            },
          bgColor: AppColors.redBorder,
          radius: BorderRadius.circular(12),

        ),

        AppButton(
          title: 'Cancel',
          textColor: AppColors.black,
          onTap: (){
            AppRoutes.pop();
          },
          bgColor: Colors.transparent,
          radius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.black,width: 1),

        ),
      ],
    );
  }
}



class SessionExpiredPopups extends StatefulWidget { // NEW
  const SessionExpiredPopups({super.key}); // NEW

  @override // NEW
  State<SessionExpiredPopups> createState() => _SessionExpiredPopupState(); // NEW
} // NEW

class _SessionExpiredPopupState extends State<SessionExpiredPopups> { // NEW
  bool _isProcessing = false; // NEW

  Future<void> _handleLogout() async { // NEW
    if (_isProcessing) return; // NEW
    setState(() { // NEW
      _isProcessing = true; // NEW
    }); // NEW

    try { // NEW
      //await AppPreferences.logout(); // NEW
      if (!mounted) return; // NEW
      Navigator.of(context, rootNavigator: true).pop(); // NEW
      AppRoutes.pushAndRemoveUntil(AppRoutes.loginScreen); // NEW
    } finally { // NEW
      if (mounted) { // NEW
        setState(() { // NEW
          _isProcessing = false; // NEW
        }); // NEW
      } // NEW
    } // NEW
  } // NEW

  @override // NEW
  Widget build(BuildContext context) { // NEW
    return PopScope( // NEW
      canPop: false, // NEW
      child: AlertDialog( // NEW
        title: const Text( // NEW
          'Session Expired', // NEW
          textAlign: TextAlign.center, // NEW
        ), // NEW
        content: const Text( // NEW
          'Your account has been logged in on another device. For your security, your session on this device has expired. Please log in again to continue.', // NEW

          textAlign: TextAlign.center, // NEW
        ), // NEW
        actionsAlignment: MainAxisAlignment.center, // NEW
        actions: [ // NEW
          SizedBox( // NEW
            width: 140, // NEW
            child: ElevatedButton( // NEW
              style: ElevatedButton.styleFrom( // NEW
                backgroundColor: AppColors.primaryButton, // NEW
                foregroundColor: Colors.white, // NEW
              ), // NEW
              onPressed: _isProcessing ? null : _handleLogout, // NEW
              child: const Text('OK'), // NEW
            ), // NEW
          ), // NEW
        ], // NEW
      ), // NEW
    ); // NEW
  } // NEW
}
