abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  LoginSuccess();
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure({required this.error});
}

class SocialLoginLoading extends LoginState {
  final String provider;
  SocialLoginLoading({required this.provider});
}

class SocialLoginSuccess extends LoginState {
  final String provider;
  final String message;
  SocialLoginSuccess({
    required this.provider,
    required this.message,
  });
}

class SocialLoginFailure extends LoginState {
  final String provider;
  final String error;
  SocialLoginFailure({
    required this.provider,
    required this.error,
  });
}

class PasswordVisibilityChanged extends LoginState {
  final bool isVisible;
  PasswordVisibilityChanged(this.isVisible);
}

class KeepMeSignedInChanged extends LoginState {
  final bool isChecked;
  KeepMeSignedInChanged({
    required this.isChecked,
  });
}

class LoginValidationState extends LoginState {
  final bool hasAtSymbol;
  final bool hasDot;
  final bool isValidEmailFormat;
  final bool hasMinLength;
  final bool hasUpperCase;
  final bool hasNumber;
  final bool hasSpecialChar;
  final bool isPasswordVisible;
  final bool isFormValid;
  final bool isKeepSignedInChecked;
  final bool isEmailValid;
  final bool isPasswordValid;
  final bool hasEmailBeenEdited;
  final bool hasPasswordBeenEdited;

  LoginValidationState({
    required this.hasAtSymbol,
    required this.hasDot,
    required this.isValidEmailFormat,
    required this.hasMinLength,
    required this.hasUpperCase,
    required this.hasNumber,
    required this.hasSpecialChar,
    required this.isPasswordVisible,
    required this.isFormValid,
    required this.isKeepSignedInChecked,
    required this.isEmailValid,
    required this.isPasswordValid,
    required this.hasEmailBeenEdited,
    required this.hasPasswordBeenEdited,
  });
}
