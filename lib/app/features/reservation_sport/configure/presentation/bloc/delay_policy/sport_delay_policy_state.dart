import 'package:equatable/equatable.dart';

enum SportConfirmationMode { automatic, manual }

class SportDelayPolicyState extends Equatable {
  final int bufferMinutes;
  final bool depositRequired;
  final int depositPercentage;
  final bool autoRefundEnabled;
  final SportConfirmationMode confirmationMode;
  final String autoCancelDelay;
  final String confirmationMessage;

  const SportDelayPolicyState({
    this.bufferMinutes = 10,
    this.depositRequired = true,
    this.depositPercentage = 20,
    this.autoRefundEnabled = true,
    this.confirmationMode = SportConfirmationMode.automatic,
    this.autoCancelDelay = '15 min sans paiement',
    this.confirmationMessage = 'Votre terrain est réservé ! À bientôt',
  });

  SportDelayPolicyState copyWith({
    int? bufferMinutes,
    bool? depositRequired,
    int? depositPercentage,
    bool? autoRefundEnabled,
    SportConfirmationMode? confirmationMode,
    String? autoCancelDelay,
    String? confirmationMessage,
  }) {
    return SportDelayPolicyState(
      bufferMinutes: bufferMinutes ?? this.bufferMinutes,
      depositRequired: depositRequired ?? this.depositRequired,
      depositPercentage: depositPercentage ?? this.depositPercentage,
      autoRefundEnabled: autoRefundEnabled ?? this.autoRefundEnabled,
      confirmationMode: confirmationMode ?? this.confirmationMode,
      autoCancelDelay: autoCancelDelay ?? this.autoCancelDelay,
      confirmationMessage: confirmationMessage ?? this.confirmationMessage,
    );
  }

  @override
  List<Object?> get props => [
        bufferMinutes,
        depositRequired,
        depositPercentage,
        autoRefundEnabled,
        confirmationMode,
        autoCancelDelay,
        confirmationMessage,
      ];
}


