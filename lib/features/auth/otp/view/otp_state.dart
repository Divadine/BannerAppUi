class OtpState {
  static const length = 4;
  final String otp;
  final bool hasError;
  final int seconds;

  const OtpState({
     this.otp ='',
     this.hasError = false ,
    this.seconds = 30,
  });

  bool get isComplete => otp.length == length;

  OtpState copyWith({String? otp, bool? hasError, int? seconds,bool clearError = false,}){
    return OtpState(
      otp: otp ?? this.otp,
      hasError:  hasError ?? this.hasError,
      seconds: seconds ?? this.seconds,
    );
  }
}