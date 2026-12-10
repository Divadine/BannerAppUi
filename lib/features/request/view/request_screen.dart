
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/request/widgets/request_widget.dart';
import 'package:banner_app/features/request/widgets/tab_items.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestScreen  extends ConsumerStatefulWidget{
  const RequestScreen({super.key});


  @override
  ConsumerState<RequestScreen> createState() => _RequestScreenState();

}

class _RequestScreenState extends ConsumerState<RequestScreen> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: 'Requests',
        titleColor: AppColors.white,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body:  Column(
        children: [

          Container(
            height: 44,
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.textFieldBorder,width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                TabItems(
                    title: 'All Request',
                    isSelected:_selectedTab == 0,
                    onTap:  () => setState(() => _selectedTab = 0)
                ),
                TabItems(
                    title: 'Download',
                    isSelected: _selectedTab == 1,
                    onTap:  () => setState(() => _selectedTab = 1),
                ),

              ],
            ),
          ),
          Expanded(
            child:_selectedTab == 0? RequestWidget(isDownload: false,isTicket: false,) :RequestWidget(isDownload: true,isTicket: false,)  , //AppIconWidget(assetPath: AssetImages.nodownloads,size: 200,)
          ),
        ],
      ),
    );
  }
}