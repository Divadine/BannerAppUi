import 'dart:ui';

import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/photo_edit/enums/qr_type.dart';
import 'package:banner_app/photo_edit/providers/qr_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class QrBottomWidget  extends ConsumerStatefulWidget {
  const QrBottomWidget({super.key});

  @override
  ConsumerState<QrBottomWidget> createState() => _QrBottomWidgetState();
}
class _QrBottomWidgetState extends ConsumerState<QrBottomWidget> {

  QrType? type;
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: EdgeInsets.only(
        left: 10,
        right: 10,
        top: 10,
        bottom: MediaQuery.of(context).viewInsets.bottom + 10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(text : 'Qr Code',fontSize: 18,fontWeight: FontWeight.bold),

          AppText(text: 'choose an type to add the Qr',fontSize: 15,color: Colors.grey),


          SizedBox(height: 10,),

          buildTextFieldWithHeading(
              title: 'QR Type',
              fieldWidget: AppDropdownField(
                  value: type,
                  hintText: 'Select qr type',
                  items: QrType.values,
                  itemLabel:(e) => e.label,

                  onChanged: (v){
                    setState(() {
                      type = v;
                      controller.clear();
                    });
                  }
              )
          ),


          const SizedBox(height: 12),

          if (type != null)
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter your ${type!.hint}',
              enabledBorder: OutlineInputBorder(borderRadius : BorderRadius.circular(10),borderSide: BorderSide(color: AppColors.textFieldBorder,width: 2)),
              focusedBorder: OutlineInputBorder(borderRadius : BorderRadius.circular(10),borderSide: BorderSide(color: AppColors.textFieldBorder,width: 2))
            ),
            onChanged: (_) => setState(() {}),
            keyboardType: type!.isNumber ? TextInputType.number : null,
          ),
          const SizedBox(height: 12),

          AppButton(
              title: 'Add QR',
              onTap: (){
                ref.read(qrProvider.notifier).addQr(controller.text);
               AppRoutes.pop();
              },
            radius: BorderRadius.circular(12),
          ),

        ],
      ),
    );
  }
}