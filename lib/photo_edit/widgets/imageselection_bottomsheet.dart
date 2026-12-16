import 'package:banner_app/core/themes/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImageSelectionBottomSheet extends StatelessWidget {
  final Widget  icon;
  final String title;
  final String subTitle;
  final VoidCallback onTap;
  const ImageSelectionBottomSheet({super.key, required this.icon, required this.title, required this.subTitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 100,
        decoration: BoxDecoration(border: Border.all(color: AppColors.textFieldBorder,width: 2),borderRadius: BorderRadius.circular(15)),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(height : 50,width: 50,child: Center(child: icon)),
            ),

            SizedBox(width: 5,),
            Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .start,
              children: [
                SizedBox(height: 5,),
                Text(title,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),softWrap: true,),
                SizedBox(height: 15,),
                Text(subTitle,style: TextStyle(fontSize: 15,color: Colors.grey),)

              ],
            )
          ],
        ),
      ),
    );
  }
}
