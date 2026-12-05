
 import 'package:banner_app/features/order_form/view/secondform/second_form_provider.dart';
import 'package:banner_app/features/request/data/enum/request_status.dart';
import 'package:banner_app/features/request/model/request_modal.dart';

 final List<RequestModal> requests =[
   RequestModal(
       orderId: 'ORD_001',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
       'https://media.architecturaldigest.com/photos/66a914f1a958d12e0cc94a8e/16:9/w_2560%2Cc_limit/DSC_5903.jpg',
       status: RequestStatus.inProgress,
       progress: 0.4
   ),
   RequestModal(
       orderId: 'ORD_001',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
       'https://media.architecturaldigest.com/photos/66a914f1a958d12e0cc94a8e/16:9/w_2560%2Cc_limit/DSC_5903.jpg',
       status: RequestStatus.approved,
       progress: 0.4
   ),
   RequestModal(
       orderId: 'ORD_001',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
       'https://media.architecturaldigest.com/photos/66a914f1a958d12e0cc94a8e/16:9/w_2560%2Cc_limit/DSC_5903.jpg',
       status: RequestStatus.accessexpired,

       progress: 1
   ),
   RequestModal(
       orderId: 'ORD_002',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
           'https://static.vecteezy.com/system/resources/thumbnails/070/848/585/small/cute-knitted-dolls-with-smiling-faces-and-colorful-winter-hats-in-a-scenic-mountain-landscape-photo.jpg',
       status: RequestStatus.cancellationRequested,
       progress: 0.4
   ),
   RequestModal(
       orderId: 'ORD_003',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
       'https://media.architecturaldigest.com/photos/66a914f1a958d12e0cc94a8e/16:9/w_2560%2Cc_limit/DSC_5903.jpg',
       status: RequestStatus.cancelled,
       progress: 0.4
   ),
   RequestModal(
       orderId: 'ORD_004',
       title: 'Politics',
       subtitle: 'TVK',
       imgUrl:
       'https://media.architecturaldigest.com/photos/66a914f1a958d12e0cc94a8e/16:9/w_2560%2Cc_limit/DSC_5903.jpg',
       status: RequestStatus.completed,
       progress: 0.9,
   ),
 ];