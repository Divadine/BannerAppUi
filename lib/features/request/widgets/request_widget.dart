
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/request/data/requestdata/request_data.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:flutter/cupertino.dart';

import 'card_container.dart';

class RequestWidget extends StatelessWidget {
  final bool isDownload;
  final bool isTicket;
  final ValueChanged<RequestModal>? onTicketTap;
  const RequestWidget({super.key, this.isDownload = false,this.isTicket = false,this.onTicketTap,});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(

      itemCount: requests.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final request =requests[index];
        return CardContainer(
          isTicket: isTicket,

          requestData:request ,
          onTap: (){
            //onTicketTap?.call(request);
            if(isDownload){
              AppRoutes.pushNamed(AppRoutes.downloadsScreen,arguments:requests[index],);
            }else if(isTicket){
              AppRoutes.pushNamed(AppRoutes.createOrderTicketForm1,arguments:request );
            }else{
              AppRoutes.pushNamed(AppRoutes.viewDetailsScreen,arguments:request );
            }
          },
        );
      }
    ).pad(16);
  }
}
