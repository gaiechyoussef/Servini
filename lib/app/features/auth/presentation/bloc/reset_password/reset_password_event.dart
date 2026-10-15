// reset_password_event.dart
abstract class ResetPasswordEvent {}

class ResetPassworSubmitted extends ResetPasswordEvent {
  final String email;

  ResetPassworSubmitted({
    required this.email,
  });
}

class ResetPassworOtpSubmitted extends ResetPasswordEvent {
  final String otp;
  ResetPassworOtpSubmitted({
    required this.otp,
  });
}

class ResetPassworOtpFilled extends ResetPasswordEvent {
  final String otp;
  ResetPassworOtpFilled({
    required this.otp,
  });
}

class ResetPassworResendOtp extends ResetPasswordEvent {
  ResetPassworResendOtp();
}

// Missing event for email validation
class ResetPasswordEmailChanged extends ResetPasswordEvent {
  final String email;

  ResetPasswordEmailChanged({required this.email});
}
