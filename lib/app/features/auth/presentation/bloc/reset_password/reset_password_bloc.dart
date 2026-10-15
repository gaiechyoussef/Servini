// reset_password_bloc.dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_event.dart';
import 'package:srp/app/features/auth/presentation/bloc/reset_password/reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final TextEditingController emailAddressTextEditingController =
      TextEditingController();
  final FocusNode emailAddressFocusNode = FocusNode();
  final TextEditingController otpTextEditingController =
      TextEditingController();

  ResetPasswordBloc() : super(ResetPasswordInitial()) {
    on<ResetPassworSubmitted>(_onResetPassworSubmitted);
    on<ResetPassworOtpSubmitted>(_onResetPassworOtpSubmitted);
    on<ResetPassworOtpFilled>(_onResetPassworOtpFilled);
    on<ResetPassworResendOtp>(_onResetPassworResendOtp);
    on<ResetPasswordEmailChanged>(_onResetPasswordEmailChanged);

    // Listen to email text changes for real-time validation
    emailAddressTextEditingController.addListener(() {
      add(ResetPasswordEmailChanged(
        email: emailAddressTextEditingController.text,
      ));
    });
  }

  void _onResetPassworSubmitted(
      ResetPassworSubmitted event, Emitter<ResetPasswordState> emit) async {
    emit(ResetPasswordLoading());

    try {
      // Example API call:
      // await authRepository.resetPassword(event.email);

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // For now, emit success - replace with actual API response handling
      emit(ResetPasswordSuccess(
          message: "Reset password email sent successfully"));
    } catch (error) {
      emit(ResetPasswordFailure(error: error.toString()));
    }
  }

  void _onResetPassworOtpSubmitted(
      ResetPassworOtpSubmitted event, Emitter<ResetPasswordState> emit) async {
    emit(ResetPasswordLoading());

    try {
      // Example API call:
      // await authRepository.verifyResetPasswordOtp(event.otp);

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // For now, emit success - replace with actual API response handling
      emit(ResetPasswordSuccess(message: "OTP verified successfully"));
    } catch (error) {
      emit(ResetPasswordFailure(error: error.toString()));
    }
  }

  void _onResetPassworOtpFilled(
      ResetPassworOtpFilled event, Emitter<ResetPasswordState> emit) async {
    otpTextEditingController.text = event.otp;
    emit(ResetPasswordOtpFilled());
  }

  FutureOr<void> _onResetPassworResendOtp(
      ResetPassworResendOtp event, Emitter<ResetPasswordState> emit) async {
    try {
      // Example API call:
      // await authRepository.resendResetPasswordOtp();

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      emit(ResetPasswordOtpResent());
    } catch (error) {
      emit(ResetPasswordFailure(error: error.toString()));
    }
  }

  // New method to handle email validation
  void _onResetPasswordEmailChanged(
      ResetPasswordEmailChanged event, Emitter<ResetPasswordState> emit) {
    if (event.email.isEmpty) {
      return;
    }

    final email = event.email;
    final hasAtSymbol = email.contains('@');
    final hasDot = email.contains('.');

    // More comprehensive email validation
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    final isValidEmailFormat = emailRegex.hasMatch(email);

    emit(ResetPasswordValidationState(
      hasAtSymbol: hasAtSymbol,
      hasDot: hasDot,
      isValidEmailFormat: isValidEmailFormat,
    ));
  }

  @override
  Future<void> close() {
    emailAddressTextEditingController.dispose();
    emailAddressFocusNode.dispose();
    otpTextEditingController.dispose();
    return super.close();
  }
}
