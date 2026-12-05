import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PriorityChip extends StatelessWidget {
  final String priority;
  const PriorityChip({super.key, required this.priority});

  Color get _color => switch (priority) {
    'Super Urgent' => Colors.white,
    'Urgent' => Colors.greenAccent,
    'Normal' => Colors.blueGrey,
    _ => Colors.grey,
  };

  String get icon => switch(priority){
    'Super Urgent' =>  AssetImages.superurgent,
    'Urgent' => AssetImages.urgent,
    'Normal' => AssetImages.normal,
    _ =>  AssetImages.normal,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.purple.withAlpha(500),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withAlpha(300),),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          AppIconWidget(assetPath: icon),
          AppText(text: priority, fontSize: 12, color: _color),
        ],
      ),
    );
  }
}