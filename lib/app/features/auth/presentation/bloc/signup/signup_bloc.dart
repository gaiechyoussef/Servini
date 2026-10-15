import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country_picker/country_picker.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/core/network/app_interceptor.dart';
import 'package:srp/core/network/mutations/mutations.dart';
import 'dart:async';
import 'signup_event.dart';
import 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  late final GraphQLClient _graphQLClient;

  // Text editing controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Focus nodes
  final FocusNode firstNameFocusNode = FocusNode();
  final FocusNode lastNameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode countryFocusNode = FocusNode();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode dateOfBirthFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  // Password visibility state
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  // Selected country
  Country? _selectedCountry = Country.tryParse('TN');
  Country? get selectedCountry => _selectedCountry;

  // Selected date of birth
  DateTime? _selectedDateOfBirth;
  DateTime? get selectedDateOfBirth => _selectedDateOfBirth;

  // Validation states - First name
  bool _isFirstNameValid = false;

  // Validation states - Last name
  bool _isLastNameValid = false;

  // Validation states - Email
  bool _hasAtSymbol = false;
  bool _hasDot = false;
  bool _isValidEmailFormat = false;

  // Validation states - Phone
  bool _isPhoneNumberValid = false;

  // Validation states - Date of birth
  bool _isDateOfBirthValid = false;

  // Validation states - Password
  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  // Validation states - Confirm password
  bool _passwordsMatch = false;

  // Getters for first name validation
  bool get isFirstNameValid => _isFirstNameValid;

  // Getters for last name validation
  bool get isLastNameValid => _isLastNameValid;

  // Getters for email validation states
  bool get hasAtSymbol => _hasAtSymbol;
  bool get hasDot => _hasDot;
  bool get isValidEmailFormat => _isValidEmailFormat;
  bool get isEmailValid => _hasAtSymbol && _hasDot && _isValidEmailFormat;

  // Getters for phone validation
  bool get isPhoneNumberValid => _isPhoneNumberValid;

  // Getters for date of birth validation
  bool get isDateOfBirthValid => _isDateOfBirthValid;

  // Getters for password validation states
  bool get hasMinLength => _hasMinLength;
  bool get hasUpperCase => _hasUpperCase;
  bool get hasNumber => _hasNumber;
  bool get hasSpecialChar => _hasSpecialChar;
  bool get isPasswordValid =>
      _hasMinLength && _hasUpperCase && _hasNumber && _hasSpecialChar;

  // Getters for confirm password validation
  bool get passwordsMatch => _passwordsMatch;

  // Overall form validation
  bool get isFormValid =>
      _isFirstNameValid &&
      _isLastNameValid &&
      isEmailValid &&
      _selectedCountry != null &&
      _isPhoneNumberValid &&
      _isDateOfBirthValid &&
      isPasswordValid &&
      _passwordsMatch;

  SignupBloc({
    required String graphqlEndpoint,
  }) : super(SignupInitial()) {
    // Initialize GraphQL client using GraphQLClientFactory
    _graphQLClient = GraphQLClientFactory.createClient(
      onRequest: (request) {},
      onResponse: (response) {
        if (response.errors != null && response.errors!.isNotEmpty) {}
      },
      onError: (error) {},
    );

    on<SignupSubmitted>(_onSignupSubmitted);
    on<SignInWithGoogle>(_onSignInWithGoogle);
    on<SignInWithApple>(_onSignInWithApple);
    on<SignInWithFacebook>(_onSignInWithFacebook);
    on<SignInWithEmail>(_onSignInWithEmail);
    on<FirstNameChanged>(_onFirstNameChanged);
    on<LastNameChanged>(_onLastNameChanged);
    on<EmailChanged>(_onEmailChanged);
    on<CountrySelected>(_onCountrySelected);
    on<PhoneNumberChanged>(_onPhoneNumberChanged);
    on<DateOfBirthSelected>(_onDateOfBirthSelected);
    on<PasswordChanged>(_onPasswordChanged);
    on<ConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<TogglePasswordVisibility>(_onTogglePasswordVisibility);
    on<ToggleConfirmPasswordVisibility>(_onToggleConfirmPasswordVisibility);
    on<ClearForm>(_onClearForm);

    // Add listeners to controllers
    firstNameController.addListener(_onFirstNameControllerChanged);
    lastNameController.addListener(_onLastNameControllerChanged);
    emailController.addListener(_onEmailControllerChanged);
    phoneController.addListener(_onPhoneControllerChanged);
    passwordController.addListener(_onPasswordControllerChanged);
    confirmPasswordController.addListener(_onConfirmPasswordControllerChanged);
  }

  void _onFirstNameControllerChanged() {
    add(FirstNameChanged(firstName: firstNameController.text));
  }

  void _onLastNameControllerChanged() {
    add(LastNameChanged(lastName: lastNameController.text));
  }

  void _onEmailControllerChanged() {
    add(EmailChanged(email: emailController.text));
  }

  void _onPhoneControllerChanged() {
    add(PhoneNumberChanged(phoneNumber: phoneController.text));
  }

  void _onPasswordControllerChanged() {
    add(PasswordChanged(password: passwordController.text));
  }

  void _onConfirmPasswordControllerChanged() {
    add(ConfirmPasswordChanged(
        confirmPassword: confirmPasswordController.text));
  }

  void _onFirstNameChanged(FirstNameChanged event, Emitter<SignupState> emit) {
    final firstName = event.firstName.trim();
    _validateFirstName(firstName);
    _emitValidationState(emit);
  }

  void _onLastNameChanged(LastNameChanged event, Emitter<SignupState> emit) {
    final lastName = event.lastName.trim();
    _validateLastName(lastName);
    _emitValidationState(emit);
  }

  void _onEmailChanged(EmailChanged event, Emitter<SignupState> emit) {
    final email = event.email.trim();
    _validateEmail(email);
    _emitValidationState(emit);
  }

  void _onCountrySelected(CountrySelected event, Emitter<SignupState> emit) {
    _selectedCountry = event.country;
    countryController.text = event.country.name;
    _emitValidationState(emit);
  }

  void _onPhoneNumberChanged(
      PhoneNumberChanged event, Emitter<SignupState> emit) {
    final phoneNumber = event.phoneNumber.trim();
    _validatePhoneNumber(phoneNumber);
    _emitValidationState(emit);
  }

  void _onDateOfBirthSelected(
      DateOfBirthSelected event, Emitter<SignupState> emit) {
    _selectedDateOfBirth = event.dateOfBirth;
    _validateDateOfBirth(event.dateOfBirth);

    final formattedDate = "${event.dateOfBirth.day.toString().padLeft(2, '0')}/"
        "${event.dateOfBirth.month.toString().padLeft(2, '0')}/"
        "${event.dateOfBirth.year.toString()}";
    dateOfBirthController.text = formattedDate;

    _emitValidationState(emit);
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<SignupState> emit) {
    final password = event.password;
    _validatePassword(password);
    _validateConfirmPassword(confirmPasswordController.text, password);
    _emitValidationState(emit);
  }

  void _onConfirmPasswordChanged(
      ConfirmPasswordChanged event, Emitter<SignupState> emit) {
    final confirmPassword = event.confirmPassword;
    _validateConfirmPassword(confirmPassword, passwordController.text);
    _emitValidationState(emit);
  }

  void _validateFirstName(String firstName) {
    _isFirstNameValid = firstName.length >= 3 && firstName.isNotEmpty;
  }

  void _validateLastName(String lastName) {
    _isLastNameValid = lastName.length >= 3 && lastName.isNotEmpty;
  }

  void _validateEmail(String email) {
    if (email.isEmpty) {
      _hasAtSymbol = false;
      _hasDot = false;
      _isValidEmailFormat = false;
      return;
    }

    // Check for @ symbol
    _hasAtSymbol = email.contains('@');

    // Check for dot
    _hasDot = email.contains('.');

    // Basic email regex validation for overall format
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    _isValidEmailFormat = emailRegex.hasMatch(email);
  }

  void _validatePhoneNumber(String phoneNumber) {
    final phoneRegex = RegExp(r'^\d{7,15}$');
    _isPhoneNumberValid =
        phoneRegex.hasMatch(phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), ''));
  }

  void _validateDateOfBirth(DateTime dateOfBirth) {
    final now = DateTime.now();
    final age = now.year - dateOfBirth.year;
    final monthDifference = now.month - dateOfBirth.month;
    final dayDifference = now.day - dateOfBirth.day;

    final actualAge =
        monthDifference < 0 || (monthDifference == 0 && dayDifference < 0)
            ? age - 1
            : age;

    _isDateOfBirthValid = actualAge >= 13;
  }

  void _validatePassword(String password) {
    _hasMinLength = password.length >= 8;
    _hasUpperCase = RegExp(r'[A-Z]').hasMatch(password);
    _hasNumber = RegExp(r'[0-9]').hasMatch(password);
    _hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
  }

  void _validateConfirmPassword(String confirmPassword, String password) {
    _passwordsMatch = confirmPassword.isNotEmpty && confirmPassword == password;
  }

  void _emitValidationState(Emitter<SignupState> emit) {
    try {
      emit(SignupValidationState(
        isFirstNameValid: _isFirstNameValid,
        isLastNameValid: _isLastNameValid,
        hasAtSymbol: _hasAtSymbol,
        hasDot: _hasDot,
        isValidEmailFormat: _isValidEmailFormat,
        isPhoneNumberValid: _isPhoneNumberValid,
        isDateOfBirthValid: _isDateOfBirthValid,
        selectedDateOfBirth: _selectedDateOfBirth,
        hasMinLength: _hasMinLength,
        hasUpperCase: _hasUpperCase,
        hasNumber: _hasNumber,
        hasSpecialChar: _hasSpecialChar,
        passwordsMatch: _passwordsMatch,
        isPasswordVisible: _isPasswordVisible,
        isConfirmPasswordVisible: _isConfirmPasswordVisible,
        selectedCountry: _selectedCountry,
        isFormValid: isFormValid,
      ));
    } catch (e) {
      logger.e(e);
    }
  }

  void _onSignupSubmitted(
      SignupSubmitted event, Emitter<SignupState> emit) async {
    if (!isFormValid) {
      return;
    }

    emit(SignupLoading());

    try {
      // Create nickname from first name and last name
      final nickname =
          '${firstNameController.text.trim()}${lastNameController.text.trim()}';

      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(signUpMutation),
          variables: {
            'input': {
              'nickname': nickname,
              'password': passwordController.text,
              'username': emailController.text.trim(),
            }
          },
          context: Context.fromList(const [
            HttpLinkHeaders(
              headers: {
                'Accept': 'application/graphql-response+json',
                'Content-Type': 'application/json',
              },
            ),
          ]),
        ),
      );

      if (result.hasException) {
        // Handle GraphQL errors
        String errorMessage = 'An error occurred during sign up';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        emit(SignupFailure(error: errorMessage));
        return;
      }

      // Check if sign-up was successful
      if (result.data != null && result.data!['signUp'] != null) {
        final userData = result.data!['signUp'];
        final userNickname = userData['nickname'];

        emit(SignupSuccess(
          message: 'Account created successfully! Welcome $userNickname!',
        ));
      } else {
        emit(const SignupFailure(error: 'Invalid response from server'));
      }
    } catch (e) {
      emit(SignupFailure(error: 'Unexpected error: ${e.toString()}'));
    }
  }

  void _onSignInWithGoogle(
      SignInWithGoogle event, Emitter<SignupState> emit) async {
    emit(const SocialSignupLoading(provider: 'Google'));

    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(const SocialSignupSuccess(
          provider: 'Google', message: 'Google sign up successful!'));
    } catch (e) {
      emit(SocialSignupFailure(provider: 'Google', error: e.toString()));
    }
  }

  void _onSignInWithApple(
      SignInWithApple event, Emitter<SignupState> emit) async {
    emit(const SocialSignupLoading(provider: 'Apple'));

    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(const SocialSignupSuccess(
          provider: 'Apple', message: 'Apple sign up successful!'));
    } catch (e) {
      emit(SocialSignupFailure(provider: 'Apple', error: e.toString()));
    }
  }

  void _onSignInWithFacebook(
      SignInWithFacebook event, Emitter<SignupState> emit) async {
    emit(const SocialSignupLoading(provider: 'Facebook'));

    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(const SocialSignupSuccess(
          provider: 'Facebook', message: 'Facebook sign up successful!'));
    } catch (e) {
      emit(SocialSignupFailure(provider: 'Facebook', error: e.toString()));
    }
  }

  void _onSignInWithEmail(
      SignInWithEmail event, Emitter<SignupState> emit) async {
    emit(const SocialSignupLoading(provider: 'Email'));

    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(const SocialSignupSuccess(
          provider: 'Email', message: 'Redirecting to login...'));
    } catch (e) {
      emit(SocialSignupFailure(provider: 'Email', error: e.toString()));
    }
  }

  void _onTogglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<SignupState> emit) {
    _isPasswordVisible = !_isPasswordVisible;
    _emitValidationState(emit);
  }

  void _onToggleConfirmPasswordVisibility(
      ToggleConfirmPasswordVisibility event, Emitter<SignupState> emit) {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    _emitValidationState(emit);
  }

  void _onClearForm(ClearForm event, Emitter<SignupState> emit) {
    // Clear all controllers
    firstNameController.clear();
    lastNameController.clear();
    emailController.clear();
    countryController.clear();
    phoneController.clear();
    dateOfBirthController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    // Reset all states
    _selectedCountry = Country.tryParse('TN');
    _selectedDateOfBirth = null;
    _isPasswordVisible = false;
    _isConfirmPasswordVisible = false;

    // Reset validation states
    _isFirstNameValid = false;
    _isLastNameValid = false;
    _hasAtSymbol = false;
    _hasDot = false;
    _isValidEmailFormat = false;
    _isPhoneNumberValid = false;
    _isDateOfBirthValid = false;
    _hasMinLength = false;
    _hasUpperCase = false;
    _hasNumber = false;
    _hasSpecialChar = false;
    _passwordsMatch = false;

    emit(SignupInitial());
  }

  @override
  Future<void> close() {
    // Remove listeners
    firstNameController.removeListener(_onFirstNameControllerChanged);
    lastNameController.removeListener(_onLastNameControllerChanged);
    emailController.removeListener(_onEmailControllerChanged);
    phoneController.removeListener(_onPhoneControllerChanged);
    passwordController.removeListener(_onPasswordControllerChanged);
    confirmPasswordController
        .removeListener(_onConfirmPasswordControllerChanged);

    // Dispose controllers
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    countryController.dispose();
    phoneController.dispose();
    dateOfBirthController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    // Dispose focus nodes
    firstNameFocusNode.dispose();
    lastNameFocusNode.dispose();
    emailFocusNode.dispose();
    countryFocusNode.dispose();
    phoneFocusNode.dispose();
    dateOfBirthFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();

    return super.close();
  }
}
