
class SignupState {
  final String name;
  final String number;
  final String? numberError;
  final String? nameError;

  const SignupState({ this.name = '',  this.number = '', this.numberError, this.nameError, });

  SignupState copyWith({String? name, String? number,  String? nameError, String? numberError,bool clearNameError  = false,bool clearNumberError  = false,}){
    return SignupState(
        name: name ?? this.name,
        number: number ?? this.number,
      nameError: clearNameError ? null : nameError ?? this.nameError,
      numberError: clearNumberError ? null : numberError ?? this.numberError,

    );
  }
}