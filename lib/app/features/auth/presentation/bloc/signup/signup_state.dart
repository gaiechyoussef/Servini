import 'package:country_picker/country_picker.dart';

abstract class SignupState {
  const SignupState();
}

class SignupInitial extends SignupState {}

class SignupValidationState extends SignupState {
  // First name validation
  final bool isFirstNameValid;

  // Last name validation
  final bool isLastNameValid;

  // Email validation
  final bool hasAtSymbol;
  final bool hasDot;
  final bool isValidEmailFormat;

  // Phone validation
  final bool isPhoneNumberValid;

  // Date of birth validation
  final bool isDateOfBirthValid;
  final DateTime? selectedDateOfBirth;

  // Password validation
  final bool hasMinLength;
  final bool hasUpperCase;
  final bool hasNumber;
  final bool hasSpecialChar;

  // Confirm password validation
  final bool passwordsMatch;

  // Password visibility
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;

  // Selected country
  final Country? selectedCountry;

  // Form validation
  final bool isFormValid;

  const SignupValidationState({
    required this.isFirstNameValid,
    required this.isLastNameValid,
    required this.hasAtSymbol,
    required this.hasDot,
    required this.isValidEmailFormat,
    required this.isPhoneNumberValid,
    required this.isDateOfBirthValid,
    required this.selectedDateOfBirth,
    required this.hasMinLength,
    required this.hasUpperCase,
    required this.hasNumber,
    required this.hasSpecialChar,
    required this.passwordsMatch,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.selectedCountry,
    required this.isFormValid,
  });
}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final String message;

  const SignupSuccess({required this.message});

  List<Object?> get props => [message];
}

class SignupFailure extends SignupState {
  final String error;

  const SignupFailure({required this.error});

  List<Object?> get props => [error];
}

class SocialSignupLoading extends SignupState {
  final String provider;

  const SocialSignupLoading({required this.provider});

  List<Object?> get props => [provider];
}

class SocialSignupSuccess extends SignupState {
  final String provider;
  final String message;

  const SocialSignupSuccess({required this.provider, required this.message});

  List<Object?> get props => [provider, message];
}

class SocialSignupFailure extends SignupState {
  final String provider;
  final String error;

  const SocialSignupFailure({required this.provider, required this.error});

  List<Object?> get props => [provider, error];
}
