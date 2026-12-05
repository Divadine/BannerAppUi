
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/data/requestdata/request_data.dart';
import 'package:flutter/cupertino.dart';

import 'card_container.dart';

class RequestWidget extends StatelessWidget {
  final bool isDownload;
  const RequestWidget({super.key, this.isDownload = false});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(

      itemCount: requests.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return CardContainer(
          requestData: requests[index],
          onTap: (){
            if(isDownload){
              AppRoutes.pushNamed(AppRoutes.downloadsScreen,arguments:requests[index],);
            }else{
              AppRoutes.pushNamed(AppRoutes.viewDetailsScreen,);
            }
          },
        );
      }
    ).pad(16);
  }
}
