import 'dart:io';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:flutter/material.dart';

void showImagePreview(BuildContext context, File file) {
  AppDialogue.showPopup(
    context: context,
    showCloseIcon: true,
    color: Colors.black,
    insetPadding: const EdgeInsets.all(20),
    contentPadding: const EdgeInsets.fromLTRB(15, 45, 15, 15),
    content: ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
        ),
        child: InteractiveViewer(
          child: Image.file(file, fit: BoxFit.contain),
        ),
      ),
    ),
  );
}