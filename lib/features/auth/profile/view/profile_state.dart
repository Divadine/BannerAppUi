
import 'package:image_picker/image_picker.dart';

class ProfileState {
  final String name;
  final String number;
  final String? alternateNumber;
  final String? mail;
  final String? selectedState;
  final String? selectedCity;
  final XFile? selectedImage;
  final bool isMobileNumberChanged;
  final bool isAlternateNumberVerified;
  final bool isMailVerified;
  final bool isProfileUpdated;

  const ProfileState({
     this.name = '',
     this.number ='',
    this.alternateNumber = '',
    this.mail = '',
    this.selectedState,
    this.selectedCity,
    this.selectedImage,
     this.isAlternateNumberVerified = false,
     this.isMailVerified = false,
     this.isProfileUpdated = false,  this.isMobileNumberChanged = false,
  });

  ProfileState copyWith({
    String? name,
    String? number,
    String? alternateNumber,
    String? mail,
    String? selectedState,
    String? selectedCity,
    bool clearCity = false,
    XFile? selectedImage,
    bool? isAlternateNumberVerified,
    bool? isMailVerified,
    bool? isProfileUpdated,
    bool? isMobileNumberChanged,

}){
    return ProfileState(
      name: name ?? this.name,
      number: number ?? this.number,
      alternateNumber: alternateNumber ?? this.alternateNumber,
      mail: mail ?? this.mail,
      selectedImage: selectedImage ?? this.selectedImage,
      selectedState: selectedState ?? this.selectedState,
      selectedCity: clearCity ? null : (selectedCity ?? this.selectedCity),
      isAlternateNumberVerified: isAlternateNumberVerified ?? this.isAlternateNumberVerified,
      isMailVerified: isMailVerified ?? this.isMailVerified,
      isProfileUpdated: isProfileUpdated ?? this.isProfileUpdated,
      isMobileNumberChanged: isMobileNumberChanged ?? this.isMobileNumberChanged,

    );
  }
}