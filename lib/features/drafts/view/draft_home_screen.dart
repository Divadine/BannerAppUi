import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_catched_network_image.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/drafts/data/draft_datas.dart';
import 'package:banner_app/features/drafts/widgets/delete_popup.dart';
import 'package:banner_app/features/drafts/widgets/draft_card_widget.dart';
import 'package:banner_app/features/drafts/widgets/no_draft_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DraftHomeScreen  extends ConsumerStatefulWidget{
  const DraftHomeScreen({super.key});


  @override
  ConsumerState<DraftHomeScreen> createState() => _DraftHomeScreenState();

}

class _DraftHomeScreenState extends ConsumerState<DraftHomeScreen> {

  void onTapDelete(String id) async{
    final result = await
    AppDialogue.showPopup(context: context, content: DeletePopup());

    if(result == true){
      /// Api here for delete
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'My Drafts',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: () => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),
      
      body: buildContent(),
    );
  }

  Widget buildContent(){

    if(drafts.isEmpty){
      return NoDraftWidget();
    }else{
      return ListView.separated(
        itemCount: drafts.length,
          itemBuilder: (context, index) {
            final draft = drafts[index];
            return DraftCardWidget(
              id: draft.id,
              title: draft.title,
              editedDate: draft.editedDate,
              status: draft.status,
              imageUrl: draft.imageUrl,
              onTap: () {
                //AppRoutes.pushNamed(AppRoutes.draftDetailsScreen,arguments: draft.id);
              },
              onDelete: (){
                onTapDelete(draft.id);
              },

            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 10,),

      ).pad();
    }
  }
}