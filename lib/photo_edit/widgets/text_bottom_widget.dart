import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/photo_edit/providers/text_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class TextBottomWidget extends ConsumerStatefulWidget {
  final String? layerId;
  final String? initialText;
  const TextBottomWidget({super.key, this.layerId, this.initialText});

  @override
  ConsumerState<TextBottomWidget> createState() => _TextBottomWidgetState();
}

class _TextBottomWidgetState extends ConsumerState<TextBottomWidget> {

  late var  textController = TextEditingController();

  bool isEdit(){
    return widget.layerId != null;
  }

  @override
  void initState() {
    super.initState();
    textController = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  void onDone() {
    final text = textController.text.trim();
    if (text.isEmpty) return;
    final notifier = ref.read(textProvider.notifier);
    if(isEdit()){
      notifier.editText(widget.layerId!, text);
    }else {
      notifier.addText(text);
    }

    Navigator.pop(context,);

  }
  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(16, 10, 16, 16+ bottomInset ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: SafeArea(
        child: Column(
          spacing: 10,
          crossAxisAlignment: .start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                height: 5,
                width: 80,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey
                ),
              ),
            ),

            Text('Add Text',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),

            TextField(
              controller: textController,
              maxLines: 5,
              decoration: InputDecoration(
                filled: true,
                  hintText: 'Enter Text ...',
                  hoverColor: Colors.blueGrey,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none
                  )
              ),
            ),

            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: OutlinedButton(
                      onPressed:  () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
                        side: BorderSide(
                            color: AppColors.button,
                        )
                      ),
                      child: Text('Cancel',style: TextStyle(color: AppColors.button),)
                  ),
                ),

                Expanded(

                    child: ValueListenableBuilder(
                        valueListenable: textController,
                        builder: (context,value,_){
                          final enabled = value.text.trim().isNotEmpty;
                          return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
                                  backgroundColor: AppColors.button
                              ),
                              onPressed: enabled ? onDone : null,
                              child: Text('Done', style: TextStyle(color: Colors.white),)
                          );
                        }
                    ),

                )
              ],
            )
          ],
        ),
      ),
    );
  }




}