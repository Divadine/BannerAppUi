class SecondFormState {
  final String? priority;
  final List<String> additionalFormats;
  final List<String> fileFormats;
  final String? bannerSize;
  final String? deliveryTime;
  final bool showErrors;

  SecondFormState({ this.priority,  this.additionalFormats = const [],  this.fileFormats = const [],  this.bannerSize,  this.deliveryTime,this.showErrors = false,});

  String? get priorityError =>
      priority == null ? 'Please select delivery priority' : null;
  String? get fileFormatError =>
      fileFormats.isEmpty ? 'Please select at least one file format' : null;
  String? get bannerSizeError =>
      bannerSize == null ? 'Please select banner size' : null;
  String? get deliveryTimeError =>
      deliveryTime == null ? 'Please select estimated delivery time' : null;

  bool get isValid =>
      priorityError == null &&
          fileFormatError == null &&
          bannerSizeError == null &&
          deliveryTimeError == null;



  SecondFormState copyWith({String? priority, List<String>? additionalFormats, List<String>? fileFormats, String? bannerSize, String? deliveryTime,bool? showErrors,}){
    return SecondFormState(
      priority: priority ?? this.priority,
      additionalFormats: additionalFormats ?? this.additionalFormats,
      fileFormats: fileFormats ?? this.fileFormats,
      bannerSize: bannerSize ?? this.bannerSize,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      showErrors: showErrors ?? this.showErrors,
    );
  }

}