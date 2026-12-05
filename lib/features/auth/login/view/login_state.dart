class LoginState{
  final String number;
  final String? errorText;

  const LoginState({ this.number = '', this.errorText});

  LoginState copyWith({String? number, String? errorText, bool clearError = false,}){
    return LoginState(
        number: number ?? this.number,
        errorText: clearError ? null : errorText ?? this.errorText,

    );
  }
}