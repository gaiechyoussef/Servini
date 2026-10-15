import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/config/utils/snack_bar_utils.dart';
import 'package:srp/core/network/mutations/mutations.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final SignInUseCase signInUseCase;

  /// Text editing controllers
  final TextEditingController emailTextEditingController =
      TextEditingController();
  final TextEditingController passwordTextEditingController =
      TextEditingController();

  /// Focus nodes
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  /// Password visibility state
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  /// Keep signed in checkbox state
  bool _isKeepSignedInChecked = false;
  bool get isKeepSignedInChecked => _isKeepSignedInChecked;

  /// Email validation states
  bool _hasAtSymbol = false;
  bool _hasDot = false;
  bool _isValidEmailFormat = false;

  /// Password validation states
  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  /// Track if fields have been edited
  bool _hasEmailBeenEdited = false;
  bool _hasPasswordBeenEdited = false;

  /// Getters for email validation states
  bool get hasAtSymbol => _hasAtSymbol;
  bool get hasDot => _hasDot;
  bool get isValidEmailFormat => _isValidEmailFormat;
  bool get isEmailValid => _hasAtSymbol && _hasDot && _isValidEmailFormat;

  /// Getters for password validation states
  bool get hasMinLength => _hasMinLength;
  bool get hasUpperCase => _hasUpperCase;
  bool get hasNumber => _hasNumber;
  bool get hasSpecialChar => _hasSpecialChar;
  bool get isPasswordValid =>
      _hasMinLength && _hasUpperCase && _hasNumber && _hasSpecialChar;
  bool get isFormValid => isEmailValid && isPasswordValid;

  LoginBloc({required this.signInUseCase}) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<SignInWithGoogle>(_onSignInWithGoogle);
    on<SignInWithApple>(_onSignInWithApple);
    on<SignInWithFacebook>(_onSignInWithFacebook);
    on<TogglePasswordVisibility>(_onTogglePasswordVisibility);
    on<ToggleKeepMeSignedInCheckBox>(_onToggleKeepMeSignedInCheckBox);
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
  }

  void _onEmailChanged(EmailChanged event, Emitter<LoginState> emit) {
    final email = event.email.trim();
    _hasEmailBeenEdited = true;
    _validateEmail(email);
    _emitValidationState(emit);
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<LoginState> emit) {
    final password = event.password;
    _hasPasswordBeenEdited = true;
    _validatePassword(password);
    _emitValidationState(emit);
  }

  void _validateEmail(String email) {
    if (email.isEmpty) {
      _hasAtSymbol = false;
      _hasDot = false;
      _isValidEmailFormat = false;
      return;
    }

    _hasAtSymbol = email.contains('@');
    _hasDot = email.contains('.');
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    _isValidEmailFormat = emailRegex.hasMatch(email);
  }

  void _validatePassword(String password) {
    _hasMinLength = password.length >= 8;
    _hasUpperCase = RegExp(r'[A-Z]').hasMatch(password);
    _hasNumber = RegExp(r'[0-9]').hasMatch(password);
    _hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
  }

  void _emitValidationState(Emitter<LoginState> emit) {
    emit(LoginValidationState(
      hasAtSymbol: _hasAtSymbol,
      hasDot: _hasDot,
      isValidEmailFormat: _isValidEmailFormat,
      hasMinLength: _hasMinLength,
      hasUpperCase: _hasUpperCase,
      hasNumber: _hasNumber,
      hasSpecialChar: _hasSpecialChar,
      isPasswordVisible: _isPasswordVisible,
      isFormValid: isFormValid,
      isKeepSignedInChecked: _isKeepSignedInChecked,
      isEmailValid: isEmailValid,
      isPasswordValid: isPasswordValid,
      hasEmailBeenEdited: _hasEmailBeenEdited,
      hasPasswordBeenEdited: _hasPasswordBeenEdited,
    ));
  }

  void _onLoginSubmitted(LoginSubmitted event, Emitter<LoginState> emit) async {
    if (!isFormValid) return;

    emit(LoginLoading());

    try {
      final params = SignInParams(
        mutation: signInMutation,
        variables: const {
          'input': {
            'username': 'adminuser',
            'password': 'adminpass123',
          },
        },
      );

      final result = await signInUseCase(params);
      if (emit.isDone) return;
      await result.fold(
        (failure) async {
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(LoginFailure(error: failure.message));
          }
        },
        (signInResponse) async {
          await setupUserSharedPreferencesUponSuccessfulLogin(
            accessToken: signInResponse.jwt,
            refreshToken: signInResponse.user.refreshToken,
            organizationId: signInResponse.user.organizationId,
            storeId: signInResponse.user.storeId,
          );
          showSnackBar(
            message: signInResponse.message,
            type: SnackBarType.success,
          );
          if (!emit.isDone) emit(LoginSuccess());
        },
      );
    } catch (e) {
      showUnexpectedErrorOccurredSnackBar();
      if (!emit.isDone) {
        emit(LoginFailure(error: e.toString()));
      }
    }
  }

  void _onSignInWithGoogle(
      SignInWithGoogle event, Emitter<LoginState> emit) async {
    emit(SocialLoginLoading(provider: 'Google'));

    try {
      ///!TODO: Implement Google sign in logic
      await Future.delayed(const Duration(seconds: 2));
      emit(SocialLoginSuccess(
          provider: 'Google', message: 'Google sign in successful!'));
    } catch (e, stackTrace) {
      logger.e('Google sign-in failed', error: e, stackTrace: stackTrace);
      emit(SocialLoginFailure(provider: 'Google', error: e.toString()));
    }
  }

  void _onSignInWithApple(
      SignInWithApple event, Emitter<LoginState> emit) async {
    logger.i('Apple sign-in initiated');
    emit(SocialLoginLoading(provider: 'Apple'));

    try {
      ///!TODO: Implement Apple sign in logic
      await Future.delayed(const Duration(seconds: 2));
      logger.i('Apple sign-in successful');
      emit(
        SocialLoginSuccess(
          provider: 'Apple',
          message: 'Apple sign in successful!',
        ),
      );
    } catch (e, stackTrace) {
      logger.e('Apple sign-in failed', error: e, stackTrace: stackTrace);
      emit(
        SocialLoginFailure(
          provider: 'Apple',
          error: e.toString(),
        ),
      );
    }
  }

  void _onSignInWithFacebook(
      SignInWithFacebook event, Emitter<LoginState> emit) async {
    logger.i('Facebook sign-in initiated');
    emit(SocialLoginLoading(provider: 'Facebook'));

    try {
      ///!TODO: Implement Facebook sign in logic
      await Future.delayed(const Duration(seconds: 2));
      logger.i('Facebook sign-in successful');
      emit(SocialLoginSuccess(
          provider: 'Facebook', message: 'Facebook sign in successful!'));
    } catch (e, stackTrace) {
      logger.e('Facebook sign-in failed', error: e, stackTrace: stackTrace);
      emit(SocialLoginFailure(provider: 'Facebook', error: e.toString()));
    }
  }

  void _onTogglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<LoginState> emit) {
    _isPasswordVisible = !_isPasswordVisible;
    logger.d('Password visibility toggled: $_isPasswordVisible');
    _emitValidationState(emit);
  }

  void _onToggleKeepMeSignedInCheckBox(
      ToggleKeepMeSignedInCheckBox event, Emitter<LoginState> emit) {
    _isKeepSignedInChecked = !_isKeepSignedInChecked;
    logger.d('Keep me signed in toggled: $_isKeepSignedInChecked');
    _emitValidationState(emit);
  }

  @override
  Future<void> close() {
    logger.d('Disposing LoginBloc resources');
    emailTextEditingController.dispose();
    passwordTextEditingController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    return super.close();
  }
}
