abstract class LoginEvent {}

class LoginSubmitted extends LoginEvent {
  LoginSubmitted();
}

class SignInWithGoogle extends LoginEvent {}

class SignInWithApple extends LoginEvent {}

class SignInWithFacebook extends LoginEvent {}

class TogglePasswordVisibility extends LoginEvent {}

class ToggleKeepMeSignedInCheckBox extends LoginEvent {}

// New validation events
class EmailChanged extends LoginEvent {
  final String email;
  EmailChanged({required this.email});
}

class PasswordChanged extends LoginEvent {
  final String password;
  PasswordChanged({required this.password});
}
