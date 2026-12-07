import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:flutter/cupertino.dart';

Widget bulletText(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        text: '•',
        fontSize: 14,
      ),
      SizedBox(width: 8),
      Expanded(
        child: AppText(
          text: text,
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
      ),
    ],
  );
}