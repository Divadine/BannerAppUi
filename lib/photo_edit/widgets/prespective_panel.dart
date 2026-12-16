
import 'dart:math';

import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class PrespectivePanel  extends ConsumerStatefulWidget {
  const PrespectivePanel({super.key});

  @override
  ConsumerState<PrespectivePanel> createState() => _PrespectivePanelState();
}

class _PrespectivePanelState extends ConsumerState<PrespectivePanel> {

  bool isHorizontal = true;
  @override
  Widget build(BuildContext context,){

    final text = ref.watch(textProvider);
    final id = ref.watch(selectedTextProvider);
    final match = text.where((t) => t.id == id);
    final layer = match.isEmpty ? null : match.first;
    if (match.isEmpty) return const SizedBox.shrink();

    final value = isHorizontal ? layer?.prespectiveHeight : layer?.prespectiveWidth;
    return Container(
      padding: EdgeInsets.all(16),
      color: AppColors.editBg,
      child: Column(
        spacing: 15,
        mainAxisSize: MainAxisSize.min,
        children: [

          Align(
           alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  pill('Horizontal',isHorizontal,(){
                    setState(() => isHorizontal = true);
                  }),

                  pill('Vertical', !isHorizontal,  (){
                    setState(() => isHorizontal = false);
                  }),

                ],
              ),
            ),
          ),

          Row(
            children: [

              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 10,
                    activeTrackColor: AppColors.button,
                    inactiveTrackColor: AppColors.greyColor,
                    overlayShape: SliderComponentShape.noOverlay,
                    thumbShape: RingThumbShape(AppColors.button),

                  ),
                  child: Slider(
                    min: -100,
                      max: 100,
                      value:value!.clamp(-100, 100),
                      onChanged:layer == null  ? null : (v) => ref.read(textProvider.notifier).setPerspective(layer.id, horizontal: isHorizontal, value: v)

                  ),
                ),
              ),

              Text('${value.round()}% ',style: TextStyle(fontWeight: FontWeight.bold),),
            ],
          ),
        ],
      ),
    );
  }

  Widget pill(String label, bool selected, VoidCallback onTap){
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          duration: Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.transparent,
          borderRadius: BorderRadius.circular(15)
        ),
        child: Text(label,style: TextStyle(fontWeight: FontWeight.bold,color: selected ? Colors.white : Colors.black),),
      ),
    );
  }


}

class RingThumbShape extends SliderComponentShape {
  final Color color;
  const RingThumbShape(this.color);

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) =>
      const Size(20, 20);

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    final canvas = context.canvas;
    canvas.drawCircle(center, 9, Paint()..color = Colors.white);
    canvas.drawCircle(
      center,
      9,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );

  }
}