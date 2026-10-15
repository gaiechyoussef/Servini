abstract class NewPasswordEvent {}

class PasswordChanged extends NewPasswordEvent {
  final String password;

  PasswordChanged({required this.password});
}

class ConfirmPasswordChanged extends NewPasswordEvent {
  final String confirmPassword;

  ConfirmPasswordChanged({required this.confirmPassword});
}

class TogglePasswordVisibility extends NewPasswordEvent {}

class ToggleConfirmPasswordVisibility extends NewPasswordEvent {}

class UpdatePasswordPressed extends NewPasswordEvent {}
