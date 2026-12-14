import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/chat/data/dummy_messages.dart';
import 'package:banner_app/features/chat/data/participants.dart';
import 'package:banner_app/features/chat/widgets/bottom.dart';
import 'package:banner_app/features/chat/widgets/message_bubble.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen  extends ConsumerStatefulWidget{
  const ChatScreen({super.key});


  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();

}

class _ChatScreenState extends ConsumerState<ChatScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.dropDownChipsBg,
      appBar: CustomAppBar(
        title: 'Message ',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: Column(
        children: [

          Container(
            width: double.infinity,
            height: 60,

            decoration: BoxDecoration(
                color: AppColors.requestBg,
              border: Border(bottom: BorderSide(color: AppColors.textFieldBorder,width: 1.5))
            ),
            child: Row(

              children: [

                Container(
                  height: 30,width: 30,
                  decoration: BoxDecoration(
                    color: AppColors.chipColor,
                    shape: BoxShape.circle,


                  ),
                  child: Center(child: AppText(text: 'CR',fontWeight: FontWeight.w600,fontSize: 13,)),
                ),

                SizedBox(width: 10,),
                Expanded(child: AppText(text: 'Correction ID: COR-001',fontSize: 14,fontWeight: FontWeight.w500,)),

                PopupMenuButton(
                  color: AppColors.white,
                  elevation: 6,
                  padding: EdgeInsets.zero,
                  offset: const Offset(0, 30),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  itemBuilder: (_) {
                     return participants.map((participant) =>
                         PopupMenuItem(
                             child: Row(
                               children: [
                                 CircleAvatar(child:participant.avatarUrl != null ? AppCachedNetworkImage(imageUrl: participant.avatarUrl!,fit: BoxFit.cover,height: 40,width: 40,borderRadius: BorderRadius.circular(100),) : AppIconWidget(assetPath: AssetImages.admin), ),
                                 SizedBox(width: 10,),
                                 AppText(text: participant.name,fontSize: 14,fontWeight: FontWeight.w500,),
                               ],
                             )
                         )
                     ).toList();
                  },
                  child: Container(
                  height: 30,width: 30,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(100),

                  ),
                  child: Center(child: AppText(text: 'AB',fontWeight: FontWeight.w600,fontSize: 13,)),
                ),
      ),




              ],
            ).pad(),
          ),

          Expanded(
              child: ListView.separated(
            
                itemCount: dummyMessages.length,
                  itemBuilder: (_,i){
            
                  return MessageBubble(message: dummyMessages[i]);
                  },
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox(height: 10,);
                },
              ),
            ),


          Bottom()
        ],
      ),


    );
  }
}