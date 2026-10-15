abstract class NewPasswordState {}

class NewPasswordInitial extends NewPasswordState {}

class NewPasswordValidationState extends NewPasswordState {
  final bool hasMinLength;
  final bool hasUpperCase;
  final bool hasNumber;
  final bool hasSpecialChar;
  final bool passwordsMatch;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;

  NewPasswordValidationState({
    required this.hasMinLength,
    required this.hasUpperCase,
    required this.hasNumber,
    required this.hasSpecialChar,
    required this.passwordsMatch,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
  });
}

class NewPasswordLoading extends NewPasswordState {}

class NewPasswordSuccess extends NewPasswordState {}

class NewPasswordError extends NewPasswordState {
  final String message;

  NewPasswordError(this.message);
}
