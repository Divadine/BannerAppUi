import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/utils/app_dialog.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/profile/view/profile_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class ProfileControllers {
  ProfileControllers(this.ref, this._isMounted, ) {
    nameController.text = ref.read(profileProvider).name;
    numberController.text = ref.read(profileProvider).number;

  }

  final WidgetRef ref;
  final bool Function() _isMounted;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController alternateNumberController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  final TextEditingController numberChangeController = TextEditingController();

  final picker = ImagePicker();

  late final  notifier = ref.read(profileProvider.notifier);


   Future<void> imagePick() async{
     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
     if(image != null && _isMounted()){
       notifier.setImage(image);
     }

   }

   Future<void> verifyAlternateNumber() async{

     final number = alternateNumberController.text.trim();
     final error = AppUtils.validateMobileNumber(number);
     if (error != null) {
       AppSnackBar.show(context:  ref.context, message: error);
       return;
     }
     if(number.length != 10) {
       AppSnackBar.show(context:  ref.context, message: 'Please enter a valid number');
       return;
     }

     if (number == numberController.text) {
       AppSnackBar.show(context:  ref.context, message: 'Alternate number should be different');
       return;
     }

     final res = await AppRoutes.pushNamed(AppRoutes.numberVerifyOtpScreen,arguments: {'type' : OTPType.mobile, 'maskedValue': number});

     if(res == true && _isMounted()){
       notifier.alternateNumberVerify(number);
     }
   }

   Future<void> mobileNumberChange() async {

     final number = numberController.text.trim();
     final error = AppUtils.validateMobileNumber(number);
     if (error != null) {
       AppSnackBar.show(context:  ref.context, message: error);
       return;
     }
     final res = await AppRoutes.pushNamed(AppRoutes.editChangeNumber,arguments: {'type' : OTPType.mobile, 'maskedValue': number});

     if(res == true && _isMounted()){
       notifier.mobileNumberVerify(number);
     }

   }

   Future<void> mailVerify() async{
     final mail = mailController.text.trim();

     final error = AppUtils.validateEmail(mail);
     if(error != null) {
       AppSnackBar.show(context: ref.context, message:error);
       return;
     }
     if(!mail.contains('@')) {
       AppSnackBar.show(context:  ref.context, message: 'Please enter a valid mail');
       return;
     }
     final res = await AppRoutes.pushNamed(AppRoutes.numberVerifyOtpScreen,arguments: {'type' : OTPType.email, 'maskedValue': mail});

     if(res == true && _isMounted()){
       notifier.mailVerify(mail);
     }

   }


   Future<void> submit() async {

     FocusManager.instance.primaryFocus?.unfocus();
     final ok = await notifier.submit();

     if(ok && _isMounted()){
       AppRoutes.pushNamed(AppRoutes.preferenceScreen);
     }

   }

  void dispose() {
    nameController.dispose();
    numberController.dispose();
    alternateNumberController.dispose();
    mailController.dispose();
  }

  void clearAllProfileData() {

    nameController.clear();
    numberController.clear();
    alternateNumberController.clear();
    mailController.clear();

    notifier.setImage(null);

    notifier.clearProfileData();
  }

}