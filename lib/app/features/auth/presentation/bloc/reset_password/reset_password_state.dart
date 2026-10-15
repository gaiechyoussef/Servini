// reset_password_state.dart
abstract class ResetPasswordState {}

class ResetPasswordInitial extends ResetPasswordState {}

class ResetPasswordLoading extends ResetPasswordState {}

class ResetPasswordSuccess extends ResetPasswordState {
  final String message;

  ResetPasswordSuccess({required this.message});
}

class ResetPasswordFailure extends ResetPasswordState {
  final String error;

  ResetPasswordFailure({required this.error});
}

class PasswordVisibilityChanged extends ResetPasswordState {
  final bool isVisible;

  PasswordVisibilityChanged(this.isVisible);
}

class ResetPasswordOtpFilled extends ResetPasswordState {
  ResetPasswordOtpFilled();
}

class ResetPasswordOtpResent extends ResetPasswordState {
  ResetPasswordOtpResent();
}

// Missing validation state that the UI is expecting
class ResetPasswordValidationState extends ResetPasswordState {
  final bool hasAtSymbol;
  final bool hasDot;
  final bool isValidEmailFormat;

  ResetPasswordValidationState({
    required this.hasAtSymbol,
    required this.hasDot,
    required this.isValidEmailFormat,
  });
}
