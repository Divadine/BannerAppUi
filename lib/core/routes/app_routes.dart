
import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/services/web_view.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/login/view/login_screen.dart';
import 'package:banner_app/features/auth/onboarding/screens/on_boarding.dart';
import 'package:banner_app/features/auth/otp/view/login_otp_screen.dart';
import 'package:banner_app/features/auth/profile/view/profile_screen.dart';
import 'package:banner_app/features/auth/signup/view/signup_screen.dart';
import 'package:banner_app/features/auth/verify_mail_phone_otp/view/number_mail_otp_screen.dart';
import 'package:banner_app/features/banner_previews/view/banner_preview_screen.dart';
import 'package:banner_app/features/call/view/%20booked_call_screen/view/booked_call_screen.dart';
import 'package:banner_app/features/call/view/call_home_screen/view/call_request_screen.dart';
import 'package:banner_app/features/category/selected_category_banner/view/selected_cat_screen.dart';
import 'package:banner_app/features/category/selected_template/view/selected_template_screen.dart';
import 'package:banner_app/features/chat/view/chat_screen.dart';
import 'package:banner_app/features/coupons/view/coupon_home/coupons_screen.dart';
import 'package:banner_app/features/coupons/view/coupondetails/coupon_details_screen.dart';
import 'package:banner_app/features/downloads/image_preview/image_preview.dart';
import 'package:banner_app/features/downloads/model/download_model.dart';
import 'package:banner_app/features/downloads/view/download_screen.dart';
import 'package:banner_app/features/drafts/view/draft_home_screen.dart';
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/seeAll_screens/upcoming_see_all.dart';
import 'package:banner_app/features/home/views/home_screen.dart';
import 'package:banner_app/features/home_search/view/search_screen.dart';
import 'package:banner_app/features/main/main_screen.dart';
import 'package:banner_app/features/notification/view/notification_screen.dart';
import 'package:banner_app/features/order_form/view/firstform/first_form_screen.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_screen.dart';
import 'package:banner_app/features/order_form/view/order_cancellation/view/cancellation_by_user_screen.dart';
import 'package:banner_app/features/order_form/view/order_detail/designcorrection/view/design_correction_screen.dart';
import 'package:banner_app/features/order_form/view/order_detail/order_details_home_screen/view/view_details_screen.dart';
import 'package:banner_app/features/order_form/view/order_sucess/view/order_sucess_screen.dart';
import 'package:banner_app/features/order_form/view/preview/preview_screen.dart';
import 'package:banner_app/features/order_form/view/price_summary/view/price_summary_screen.dart';
import 'package:banner_app/features/order_form/view/secondform/second_form_screen.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_screen.dart';
import 'package:banner_app/features/preference_choose/models/preference_model.dart';
import 'package:banner_app/features/preference_choose/views/preference_screen.dart';
import 'package:banner_app/features/profile/change_number/edit_change_number.dart';
import 'package:banner_app/features/profile/delete_account/delete_account_screen.dart';
import 'package:banner_app/features/profile/profile_home_screen/views/profile_home_screen.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:banner_app/features/request/view/request_screen.dart';
import 'package:banner_app/features/savedbanner/views/saved_banner_screen.dart';
import 'package:banner_app/features/tickets/data/ticket_home_data.dart';
import 'package:banner_app/features/tickets/views/app_related_issue/app_ticket_form1.dart';
import 'package:banner_app/features/tickets/views/order_related_issue/order_ticket_form1.dart';
import 'package:banner_app/features/tickets/views/order_related_issue/user_ordered_screen.dart';
import 'package:banner_app/features/tickets/views/ticket_details_screen/ticket_details_screen.dart';
import 'package:banner_app/features/tickets/views/ticket_home_screen/ticket_home_sceen.dart';
import 'package:banner_app/features/upload/view/preview_screen_with_photo.dart';
import 'package:banner_app/photo_edit/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/order_form/view/advance_payment/view/advance_payment_screen.dart';
import '../../features/order_form/view/order_detail/correction_payment/correction_payment_success_screen.dart';
import '../../features/order_form/view/order_detail/editdetails/view/edit_details_correction_screen.dart';

class AppRoutes {

  static const onBoardingScreen = "/onBoardingScreen";
  static const loginScreen = "/loginScreen";
  static const signUpScreen = "/signUpScreen";
  static const otpScreen = "/otpScreen";
  static const profileScreen = "/profileScreen";
  static const numberVerifyOtpScreen = "/numberVerifyOtpScreen";
  static const preferenceScreen = "/preferenceScreen";
  static const homeScreen = "/homeScreen";
  static const searchScreen = "/searchScreen";
  static const selectedTemplateScreen = "/selectedTemplateScreen";
  static const mainScreen = "/mainScreen";
  static const categoryBannerScreen = "/categoryBannerScreen";
  static const firstFormScreen = "/firstFormScreen";
  static const secondFormScreen = "/secondFormScreen";
  static const thirdFormScreen = "/thirdFormScreen";
  static const fourthFormScreen = "/fourthFormScreen";
  static const previewScreen = "/previewScreen";
  static const priceSummaryScreen = "/priceSummaryScreen";
  static const advancePaymentScreen = "/advancePaymentScreen";
  static const orderSuccessScreen = "/orderSuccessScreen";
  static const viewDetailsScreen = "/viewDetailsScreen";
  static const previewUploadScreen = "/previewUploadScreen";
  static const requestScreen = "/requestScreen";
  static const downloadsScreen = "/downloadsScreen";
  static const imageFilePreview = "/imageFilePreview";
  static const profileHomeScreen = "/profileHomeScreen";
  static const editDetailsCorrectionScreen = "/editDetailsCorrectionScreen";
  static const designCorrectionScreen = "/designCorrectionScreen";
  static const correctionPaymentScreen = "/correctionPaymentScreen";
  static const cancellationByUserScreen = "/cancellationByUserScreen";
  static const webViewScreen = "/webViewScreen";
  static const deleteAccountScreen = "/deleteAccountScreen";
  static const couponsScreen = "/couponsScreen";
  static const couponDetailsScreen = "/couponDetailsScreen";
  static const savedBannerScreen = "/savedBannerScreen";
  static const upcomingSeeAll = "/upcomingSeeAll";
  static const ticketsScreen = "/ticketsScreen";
  static const userOrderedScreen = "/userOrderedScreen";
  static const createOrderTicketForm1 = "/createOrderTicketForm1";
  static const createAppTicketForm1 = "/createAppTicketForm1";
  static const ticketDetailsScreen = "/ticketDetailsScreen";
  static const draftHomeScreen = "/draftHomeScreen";
  static const bannerPreviewScreen = "/bannerPreviewScreen";
  static const callRequestScreen = "/callRequestScreen";
  static const bookedCallScreen = "/bookedCallScreen";
  static const notificationScreen = "/notificationScreen";
  static const chatScreen = "/chatScreen";
  static const mainScreenPhoto = "/mainScreenPhoto";
  static const editChangeNumber = "/editChangeNumber";



 static final GoRouter  router =  GoRouter(
     navigatorKey: AppUtils.navigatorKey,
   initialLocation: onBoardingScreen,
     routes: [
       GoRoute(
           path: '/mainScreen',
          name: mainScreen,
         builder: (context, state) => MainScreen(),
       ),
       GoRoute(
         path: '/onBoardingScreen',
         name: onBoardingScreen,
         builder: (context, state) => OnBoardingScreen(),
       ),

       GoRoute(
         path: '/loginScreen',
         name: loginScreen,
         builder: (context, state) => LoginScreen(),
       ),

       GoRoute(
         path: '/signUpScreen',
         name: signUpScreen,
         builder: (context, state) => SignUpScreen(),
       ),

       GoRoute(
         path: '/otpScreen',
         name: otpScreen,
         builder: (context, state) => OtpScreen(),
       ),

       GoRoute(
         path: '/profileScreen',
         name: profileScreen,
         builder: (context, state) {
           final isFromEdit = state.extra as bool? ?? false;

           return ProfileScreen(
             isFromEdit: isFromEdit,
           );
         },
       ),
       GoRoute(
         path: '/numberVerifyOtpScreen',
         name: numberVerifyOtpScreen,
         builder: (context, state){
           final args = state.extra as Map<String, dynamic>;
           return NumberVerifyOtpScreen(type: args['type'] as OTPType, maskedValue: args['maskedValue'] as String,);
         }
       ),


       GoRoute(
         path: '/editChangeNumber',
         name: editChangeNumber,
         builder: (context, state) => EditChangeNumber(),
       ),

       GoRoute(
         path: '/preferenceScreen',
         name: preferenceScreen,
         builder: (context, state) => PreferencesScreen(),
       ),

       GoRoute(
         path: '/homeScreen',
         name: homeScreen,
         builder: (context, state) => HomeScreen(),
       ),
       GoRoute(
         path: '/searchScreen',
         name: searchScreen,
         builder: (context, state) => SearchScreen(),
       ),

       GoRoute(
         path: '/upcomingSeeAll',
         name: upcomingSeeAll,
         builder: (context, state) {
           final args = state.extra as SeeAllType?;
           return UpcomingSeeAll(type: args ?? SeeAllType.none,);
         }
       ),


       GoRoute(
         path: '/selectedTemplateScreen',
         name: selectedTemplateScreen,
         builder: (context, state) {
           final banner = state.extra as BannerModel?;
           if (banner == null) {
             return const Scaffold(
               body: Center(child: Text('Banner not found')),
             );
           }
           return SelectedTemplateScreen(banner: banner);
         },
       ),

       GoRoute(
           path: '/categoryBannerScreen',
           name: categoryBannerScreen,

           builder: (context, state) {
             final category = state.extra as PreferenceModel;

             return CategoryBannerScreen(category: category,);
           },
       ),

       GoRoute(
         path: '/firstFormScreen',
         name: firstFormScreen,
         builder: (context, state) {
           debugPrint('extra = ${state.extra}');
           final banner = state.extra as BannerModel?;

           return FirstFormScreen(banner: banner,);
         }
       ),

       GoRoute(
         path: '/secondFormScreen',
         name: secondFormScreen,
         builder: (context, state) => SecondFormScreen(),
       ),
       GoRoute(
         path: '/thirdFormScreen',
         name: thirdFormScreen,
         builder: (context, state) => ThirdFormScreen(),
       ),
       GoRoute(
         path: '/fourthFormScreen',
         name: fourthFormScreen,
         builder: (context, state) => FourthFormScreen(),
       ),
       GoRoute(
         path: '/previewScreen',
         name: previewScreen,
         builder: (context, state) => PreviewScreen(),
       ),

       GoRoute(
           path: '/priceSummaryScreen',
           name: priceSummaryScreen,
           builder: (context, state) => PriceSummaryScreen(),
       ),

       GoRoute(
           path: '/advancePaymentScreen',
           name: advancePaymentScreen,
           builder: (context, state) => AdvancePaymentScreen(),
       ),

       GoRoute(
         path: '/orderSuccessScreen',
         name: orderSuccessScreen,
         builder: (context, state) => OrderSuccessScreen(),
       ),
       GoRoute(
         path: '/viewDetailsScreen',
         name: viewDetailsScreen,
         builder: (context, state) => ViewDetailsScreen(),
       ),

       GoRoute(
         path: '/previewUploadScreen',
         name: previewUploadScreen,
         builder: (context, state) {
           final args = state.extra as String;
           return PreviewScreenWithPhoto(photo: args,);
         },
       ),

       GoRoute(
         path: '/requestScreen',
         name: requestScreen,
         builder: (context, state) => RequestScreen(),
       ),
       GoRoute(
           path: '/downloadsScreen',
           name: downloadsScreen,
           builder: (context, state) {
             final args = state.extra as RequestModal;
             return DownloadScreen(requestData: args,);
           }
       ),


       GoRoute(
         path: '/imageFilePreview',
         name: imageFilePreview,
         builder: (context, state) {
           final args = state.extra as DownloadFile;
           return  ImagePreview(photo: args,);
         },
       ),
       GoRoute(
         path: '/profileHomeScreen',
         name: profileHomeScreen,
         builder: (context, state) => ProfileHomeScreen()

       ),

       GoRoute(
           path: '/editDetailsCorrectionScreen',
           name: editDetailsCorrectionScreen,
           builder: (context, state) => EditDetailsCorrectionScreen()
       ),
       GoRoute(
           path: '/designCorrectionScreen',
           name: designCorrectionScreen,
           builder: (context, state) => DesignCorrectionScreen()
       ),
       GoRoute(
           path: '/correctionPaymentScreen',
           name: correctionPaymentScreen,
           builder: (context, state) => CorrectionPaymentSuccessScreen()
       ),
       GoRoute(
           path: '/cancellationByUserScreen',
           name: cancellationByUserScreen,
           builder: (context, state) => CancellationByUserScreen()
       ),
       GoRoute(
         path: '/webViewScreen',
         name: webViewScreen,
         builder: (context, state) {
           final model = state.extra as WebViewModel;
           return WebViewScreen(model: model);
         },
       ),

       GoRoute(
           path: '/deleteAccountScreen',
           name: deleteAccountScreen,
           builder: (context, state) => DeleteAccountScreen()
       ),

       GoRoute(
         path: '/couponsScreen',
         name: couponsScreen,
         builder: (context, state) {
           final isFromForm = state.extra as bool? ?? false;
           return CouponsScreen(isFromForm: isFromForm);
         },
       ),
       GoRoute(
           path: '/couponDetailsScreen',
           name: couponDetailsScreen,
           builder: (context, state) {
             final isFromForm = state.extra as bool? ?? false;
             return CouponDetailsScreen(isFromForm: isFromForm,);
           }
       ),

       GoRoute(
           path: '/savedBannerScreen',
           name: savedBannerScreen,
           builder: (context, state) => SavedBannerScreen()
       ),

       GoRoute(
           path: '/ticketsScreen',
           name: ticketsScreen,
           builder: (context, state) => TicketsHomeScreen()
       ),
       GoRoute(
           path: '/userOrderedScreen',
           name: userOrderedScreen,
           builder: (context, state) => UserOrderedScreen()
       ),
       GoRoute(
           path: '/createOrderTicketForm1',
           name: createOrderTicketForm1,
           builder: (context, state) {
             final args = state.extra as RequestModal;
             return CreateOrderTicketForm(requestData: args,);
           }
       ),
       GoRoute(
           path: '/createAppTicketForm1',
           name: createAppTicketForm1,
           builder: (context, state) => AppTicketForm1()
       ),

       GoRoute(
           path: '/draftHomeScreen',
           name: draftHomeScreen,
           builder: (context, state) => DraftHomeScreen()
       ),
       GoRoute(
           path: '/ticketDetailsScreen',
           name: ticketDetailsScreen,
           builder: (context, state) {
             final args = state.extra as String;
             return TicketDetailsScreen(banners: banners.firstWhere((element) => element.id == args),);
           }
       ),


       GoRoute(
           path: '/bannerPreviewScreen',
           name: bannerPreviewScreen,
           builder: (context, state) => BannerPreviewScreen()
       ),

       GoRoute(
           path: '/callRequestScreen',
           name: callRequestScreen,
           builder: (context, state) => CallRequestScreen()
       ),

       GoRoute(
           path: '/bookedCallScreen',
           name: bookedCallScreen,
           builder: (context, state) => BookedCallScreen()
       ),

       GoRoute(
           path: '/notificationScreen',
           name: notificationScreen,
           builder: (context, state) => NotificationScreen()
       ),

       GoRoute(
           path: '/chatScreen',
           name: chatScreen,
           builder: (context, state) => ChatScreen()
       ),

       GoRoute(
         path: '/mainScreenPhoto',
         name: mainScreenPhoto,
         builder: (context, state) {
           final banner = state.extra as BannerModel;

           return MainScreenPhoto( banner: banner, );
         },
       ),
     ]
 );


  static void pop([dynamic result]) {
    router.pop(result);
  }

  static Future<T?> pushNamed<T>(String name, {dynamic arguments}) {
    return router.pushNamed<T>(name, extra: arguments);
  }

  static void replaceNamed(String name, {dynamic arguments}) {
    router.replaceNamed(name, extra: arguments);
  }

  static void pushAndRemoveUntil(String name, {dynamic arguments}) {
    router.go(name, extra: arguments);
  }

}
