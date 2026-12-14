import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/chat/model/chats_me_opposite.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessageBubble extends StatefulWidget {
  final ChatMessage message;
  const MessageBubble({super.key, required this.message});

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {

  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    final mine = widget.message.isMine;


        return GestureDetector(
          onLongPress: (){
            setState(() {
              isSelected = !isSelected;
            });

            AppUiHelper.showBottomSheet(
              showHandle: true,
                isDismissible: true,
                context: context,
                child: Center(child: AppText(text: 'hi')),
            );
            debugPrint('Message selected: $isSelected');
          },
          child: Container(
            decoration: BoxDecoration(
              color:isSelected ? AppColors.selectedMsgBg :  mine ? AppColors.primaryButton :Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),

            child: widget.message.isMine ? _mine(MediaQuery.of(context).size.width) : _other(MediaQuery.of(context).size.width),
          ).pad(),
        );



  }

  Widget _mine(double maxW){
    return  Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
              alignment: Alignment.centerLeft,
              child: AppText(text: widget.message.message,fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.white,).padLeft()
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(text: widget.message.time,fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.white,),
                SizedBox(width: 4),
                Icon(Icons.done_all, size: 12, color: AppColors.white),
              ],
            ).pad(),
          )
        ],
      ),
    );
  }

  Widget _other(double maxW){
    return Row(
      crossAxisAlignment: .start,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.chipColor,
            shape: BoxShape.circle,
          ),
          clipBehavior: Clip.antiAlias,
          child: widget.message.avatarUrl != null  &&    widget.message.avatarUrl!.isNotEmpty ?  AppCachedNetworkImage(
              imageUrl: widget.message.avatarUrl!,
            fit: BoxFit.cover,
            width: 30,
            height: 30,
            borderRadius: BorderRadius.circular(100),
            errorWidget: AppIconWidget(assetPath: AssetImages.admin,height: 20,),
          ) : Center(child: AppIconWidget(assetPath: AssetImages.admin,height: 20,)),
        ),
         SizedBox(width: 8),
        Flexible(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    AppText(text: widget.message.senderName ?? '',fontWeight: FontWeight.w500,fontSize: 12,color: AppColors.primaryButton,),
                    const SizedBox(width: 8),
                    AppText(text: widget.message.role ?? '',fontWeight: FontWeight.w500,fontSize: 12,color: AppColors.primaryButton,),
                    const SizedBox(width: 8),
                    if(widget.message.isEdited)...[
                      AppText(text: 'Edited',fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.greyText,),
                    ],
                  ],
                ),

                AppText(text: widget.message.message,fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.black,),

                if (widget.message.actions.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: widget.message.actions.map((a) {
                      return GestureDetector(
                        onTap: a.onTap,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: a.color,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: AppText(
                            text: a.label,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
                Align(
                    alignment: Alignment.centerRight,
                    child: AppText(text: widget.message.time,fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.greyText,)
                ),


              ],
            ).pad(),
          ),
        )
      ],
    );
  }
}
