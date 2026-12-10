
import 'package:banner_app/core/images/asset_images.dart';
import 'package:flutter/cupertino.dart';

class NoDraftWidget extends StatelessWidget {
  const NoDraftWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: ClipRRect(
            child: Image.asset( AssetImages.noDraft,)
        )
    );;
  }
}
