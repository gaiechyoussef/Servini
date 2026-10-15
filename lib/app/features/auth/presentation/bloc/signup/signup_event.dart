import 'package:country_picker/country_picker.dart';

abstract class SignupEvent {
  const SignupEvent();

  List<Object?> get props => [];
}

class SignupSubmitted extends SignupEvent {
  const SignupSubmitted();
}

class SignInWithGoogle extends SignupEvent {
  const SignInWithGoogle();
}

class SignInWithApple extends SignupEvent {
  const SignInWithApple();
}

class SignInWithFacebook extends SignupEvent {
  const SignInWithFacebook();
}

class SignInWithEmail extends SignupEvent {
  const SignInWithEmail();
}

class FirstNameChanged extends SignupEvent {
  final String firstName;

  const FirstNameChanged({required this.firstName});

  @override
  List<Object?> get props => [firstName];
}

class LastNameChanged extends SignupEvent {
  final String lastName;

  const LastNameChanged({required this.lastName});

  @override
  List<Object?> get props => [lastName];
}

class EmailChanged extends SignupEvent {
  final String email;

  const EmailChanged({required this.email});

  @override
  List<Object?> get props => [email];
}

class CountrySelected extends SignupEvent {
  final Country country;

  const CountrySelected({required this.country});

  @override
  List<Object?> get props => [country];
}

class PhoneNumberChanged extends SignupEvent {
  final String phoneNumber;

  const PhoneNumberChanged({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

class DateOfBirthSelected extends SignupEvent {
  final DateTime dateOfBirth;

  const DateOfBirthSelected({required this.dateOfBirth});

  @override
  List<Object?> get props => [dateOfBirth];
}

class PasswordChanged extends SignupEvent {
  final String password;

  const PasswordChanged({required this.password});

  @override
  List<Object?> get props => [password];
}

class ConfirmPasswordChanged extends SignupEvent {
  final String confirmPassword;

  const ConfirmPasswordChanged({required this.confirmPassword});

  @override
  List<Object?> get props => [confirmPassword];
}

class TogglePasswordVisibility extends SignupEvent {
  const TogglePasswordVisibility();
}

class ToggleConfirmPasswordVisibility extends SignupEvent {
  const ToggleConfirmPasswordVisibility();
}

class ClearForm extends SignupEvent {
  const ClearForm();
}
