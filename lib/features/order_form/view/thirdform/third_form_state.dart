import 'dart:io';

class ThirdFormState {
  final File? photo;
  final String? mainHeading;
  final String? greetingMessage;
  final String? footerText;
  final String?designInstruction;
  final String? refImage;
  final String? refInstruction;

  ThirdFormState({this.photo , this.mainHeading = '', this.greetingMessage= '', this.footerText= '', this.designInstruction= '', this.refImage= '', this.refInstruction = ''});

  ThirdFormState copyWith({File? photo,bool clearPhoto = false, String? mainHeading, String? greetingMessage, String? footerText, String? designInstruction, String? refImage,String? refInstruction}){
    return ThirdFormState(
      photo: clearPhoto ? null : (photo ?? this.photo),
      mainHeading: mainHeading ?? this.mainHeading,
      greetingMessage: greetingMessage ?? this.greetingMessage,
      footerText: footerText ?? this.footerText,
      designInstruction: designInstruction ?? this.designInstruction,
      refInstruction: refInstruction ?? this.refInstruction,
    );
  }
}