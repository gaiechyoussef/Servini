import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/new_password/new_password_state.dart';

class NewPasswordBloc extends Bloc<NewPasswordEvent, NewPasswordState> {
  // Text editing controllers
  final TextEditingController passwordTextEditingController =
      TextEditingController();
  final TextEditingController confirmPasswordTextEditingController =
      TextEditingController();

  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  bool _isConfirmPasswordVisible = false;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  // Password validation properties
  bool _hasMinLength = false;
  bool get hasMinLength => _hasMinLength;

  bool _hasUpperCase = false;
  bool get hasUpperCase => _hasUpperCase;

  bool _hasNumber = false;
  bool get hasNumber => _hasNumber;

  bool _hasSpecialChar = false;
  bool get hasSpecialChar => _hasSpecialChar;

  bool _passwordsMatch = false;
  bool get passwordsMatch => _passwordsMatch;

  NewPasswordBloc() : super(NewPasswordInitial()) {
    // Listen to password changes for validation
    passwordTextEditingController.addListener(_validatePassword);
    confirmPasswordTextEditingController.addListener(_validatePasswordMatch);

    on<TogglePasswordVisibility>(_onTogglePasswordVisibility);
    on<ToggleConfirmPasswordVisibility>(_onToggleConfirmPasswordVisibility);
    on<PasswordChanged>(_onPasswordChanged);
    on<ConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<UpdatePasswordPressed>(_onUpdatePasswordPressed);
  }

  void _validatePassword() {
    final password = passwordTextEditingController.text;

    // Check length (8-20 characters)
    _hasMinLength = password.length >= 8 && password.length <= 20;

    // Check for uppercase letter
    _hasUpperCase = password.contains(RegExp(r'[A-Z]'));

    // Check for number
    _hasNumber = password.contains(RegExp(r'[0-9]'));

    // Check for special character
    _hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    // Also validate password match when password changes
    _validatePasswordMatch();

    add(PasswordChanged(password: password));
  }

  void _validatePasswordMatch() {
    _passwordsMatch = passwordTextEditingController.text.isNotEmpty &&
        passwordTextEditingController.text ==
            confirmPasswordTextEditingController.text;

    if (confirmPasswordTextEditingController.text.isNotEmpty) {
      add(ConfirmPasswordChanged(
          confirmPassword: confirmPasswordTextEditingController.text));
    }
  }

  void _onTogglePasswordVisibility(
    TogglePasswordVisibility event,
    Emitter<NewPasswordState> emit,
  ) {
    _isPasswordVisible = !_isPasswordVisible;
    emit(NewPasswordValidationState(
      hasMinLength: _hasMinLength,
      hasUpperCase: _hasUpperCase,
      hasNumber: _hasNumber,
      hasSpecialChar: _hasSpecialChar,
      passwordsMatch: _passwordsMatch,
      isPasswordVisible: _isPasswordVisible,
      isConfirmPasswordVisible: _isConfirmPasswordVisible,
    ));
  }

  void _onToggleConfirmPasswordVisibility(
    ToggleConfirmPasswordVisibility event,
    Emitter<NewPasswordState> emit,
  ) {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    emit(NewPasswordValidationState(
      hasMinLength: _hasMinLength,
      hasUpperCase: _hasUpperCase,
      hasNumber: _hasNumber,
      hasSpecialChar: _hasSpecialChar,
      passwordsMatch: _passwordsMatch,
      isPasswordVisible: _isPasswordVisible,
      isConfirmPasswordVisible: _isConfirmPasswordVisible,
    ));
  }

  void _onPasswordChanged(
    PasswordChanged event,
    Emitter<NewPasswordState> emit,
  ) {
    emit(NewPasswordValidationState(
      hasMinLength: _hasMinLength,
      hasUpperCase: _hasUpperCase,
      hasNumber: _hasNumber,
      hasSpecialChar: _hasSpecialChar,
      passwordsMatch: _passwordsMatch,
      isPasswordVisible: _isPasswordVisible,
      isConfirmPasswordVisible: _isConfirmPasswordVisible,
    ));
  }

  void _onConfirmPasswordChanged(
    ConfirmPasswordChanged event,
    Emitter<NewPasswordState> emit,
  ) {
    emit(NewPasswordValidationState(
      hasMinLength: _hasMinLength,
      hasUpperCase: _hasUpperCase,
      hasNumber: _hasNumber,
      hasSpecialChar: _hasSpecialChar,
      passwordsMatch: _passwordsMatch,
      isPasswordVisible: _isPasswordVisible,
      isConfirmPasswordVisible: _isConfirmPasswordVisible,
    ));
  }

  void _onUpdatePasswordPressed(
    UpdatePasswordPressed event,
    Emitter<NewPasswordState> emit,
  ) {
    // Check if all validations pass
    if (_hasMinLength &&
        _hasUpperCase &&
        _hasNumber &&
        _hasSpecialChar &&
        _passwordsMatch) {
      emit(NewPasswordLoading());
      // For now, just emit success
      emit(NewPasswordSuccess());
    } else {
      emit(NewPasswordError("Please ensure all password requirements are met"));
    }
  }

  bool get isFormValid =>
      _hasMinLength &&
      _hasUpperCase &&
      _hasNumber &&
      _hasSpecialChar &&
      _passwordsMatch;

  @override
  Future<void> close() {
    passwordTextEditingController.dispose();
    confirmPasswordTextEditingController.dispose();
    confirmPasswordFocusNode.dispose();
    passwordFocusNode.dispose();
    return super.close();
  }
}
