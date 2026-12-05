import 'package:banner_app/core/utils/app_utils.dart';

class FirstFormState {
  final String name;
  final String mobileNumber;
  final String alternateMobileNumber;
  final String email;

  const FirstFormState({
    this.name = '',
    this.mobileNumber= '',
    this.alternateMobileNumber= '',
    this.email= ''
  });


  FirstFormState copyWith({String? name, String? mobileNumber, String? alternateMobileNumber, String? email}){
    return FirstFormState(
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      alternateMobileNumber: alternateMobileNumber ?? this.alternateMobileNumber,
      email: email ?? this.email
    );
  }
  bool get isValid =>
      AppUtils.validateName(name) == null &&
          AppUtils.validateMobileNumber(mobileNumber) == null &&
          AppUtils.validateEmail(email) == null &&
          (alternateMobileNumber.trim().isEmpty ||
              AppUtils.validateMobileNumber(alternateMobileNumber) == null);
}