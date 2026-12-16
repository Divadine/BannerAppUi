import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/photo_edit/enums/shapes.dart';
import 'package:banner_app/photo_edit/providers/shape_provider.dart';
import 'package:banner_app/photo_edit/widgets/shape_paniter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ShapeWidget extends ConsumerWidget {
  const ShapeWidget({super.key, required this.onClose});
  final VoidCallback onClose;

  static const labels = {
    ShapeType.rectangle: 'Rectangle',
    ShapeType.circle: 'Circle',
    ShapeType.star5: 'Star 5',
    ShapeType.triangle: 'Triangle',
    ShapeType.rightTriangle: 'Right Triangle',
    ShapeType.star6: 'Star 6',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(

      decoration: BoxDecoration( color: AppColors.pureWhite,border: Border(top: BorderSide(color: AppColors.textFieldBorder,width: 1.5))),
       child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
             Text('Shapes',style: TextStyle(fontWeight: FontWeight.bold)).padLeft(),

              Spacer(),
              IconButton(onPressed: onClose, icon:  Icon(Icons.close,color: Colors.black,)),
            ],
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ShapeType.values.map((type) {
                return GestureDetector(
                  onTap: () =>ref.read(shapeProvider.notifier).addShape(type),

                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 40,
                          height: 40,
                          child: CustomPaint(
                            //: Text('custom paint',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 10),),
                            painter: ShapePainter(
                              type: type,
                              color:  AppColors.chipColor,
                              strokeColor:  AppColors.button,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(labels[type]!,style: const TextStyle(fontSize: 10)),

                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}