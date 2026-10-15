import 'package:equatable/equatable.dart';

class BeautyGeneralSettingsState extends Equatable {
  final bool isReservationEnabled;
  final bool groupReservationsEnabled;
  final int modificationLimitMinutes;
  final int cancellationLimitMinutes;
  final String cancellationPolicyMessage;
  final bool depositRequired;
  final int depositPercentage;
  final bool autoRefundEnabled;

  const BeautyGeneralSettingsState({
    this.isReservationEnabled = true,
    this.groupReservationsEnabled = false,
    this.modificationLimitMinutes = 30,
    this.cancellationLimitMinutes = 30,
    this.cancellationPolicyMessage = '30 min de retard = annulée',
    this.depositRequired = true,
    this.depositPercentage = 20,
    this.autoRefundEnabled = false,
  });

  BeautyGeneralSettingsState copyWith({
    bool? isReservationEnabled,
    bool? groupReservationsEnabled,
    int? modificationLimitMinutes,
    int? cancellationLimitMinutes,
    String? cancellationPolicyMessage,
    bool? depositRequired,
    int? depositPercentage,
    bool? autoRefundEnabled,
  }) {
    return BeautyGeneralSettingsState(
      isReservationEnabled: isReservationEnabled ?? this.isReservationEnabled,
      groupReservationsEnabled:
          groupReservationsEnabled ?? this.groupReservationsEnabled,
      modificationLimitMinutes:
          modificationLimitMinutes ?? this.modificationLimitMinutes,
      cancellationLimitMinutes:
          cancellationLimitMinutes ?? this.cancellationLimitMinutes,
      cancellationPolicyMessage:
          cancellationPolicyMessage ?? this.cancellationPolicyMessage,
      depositRequired: depositRequired ?? this.depositRequired,
      depositPercentage: depositPercentage ?? this.depositPercentage,
      autoRefundEnabled: autoRefundEnabled ?? this.autoRefundEnabled,
    );
  }

  @override
  List<Object?> get props => [
        isReservationEnabled,
        groupReservationsEnabled,
        modificationLimitMinutes,
        cancellationLimitMinutes,
        cancellationPolicyMessage,
        depositRequired,
        depositPercentage,
        autoRefundEnabled,
      ];
}


