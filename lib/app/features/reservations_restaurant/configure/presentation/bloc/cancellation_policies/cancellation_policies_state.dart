import 'package:equatable/equatable.dart';

class CancellationPoliciesState extends Equatable {
  final bool isAutoBlacklistEnabled;
  final int noShowThreshold;

  const CancellationPoliciesState({
    this.isAutoBlacklistEnabled = false,
    this.noShowThreshold = 3,
  });

  CancellationPoliciesState copyWith({
    bool? isAutoBlacklistEnabled,
    int? noShowThreshold,
  }) {
    return CancellationPoliciesState(
      isAutoBlacklistEnabled:
          isAutoBlacklistEnabled ?? this.isAutoBlacklistEnabled,
      noShowThreshold: noShowThreshold ?? this.noShowThreshold,
    );
  }

  @override
  List<Object?> get props => [
        isAutoBlacklistEnabled,
        noShowThreshold,
      ];
}

