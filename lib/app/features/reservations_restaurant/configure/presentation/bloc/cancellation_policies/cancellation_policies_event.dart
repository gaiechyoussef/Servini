abstract class CancellationPoliciesEvent {}

class ToggleAutoBlacklistEvent extends CancellationPoliciesEvent {
  final bool isEnabled;

  ToggleAutoBlacklistEvent({required this.isEnabled});
}

class SetNoShowThresholdEvent extends CancellationPoliciesEvent {
  final int threshold;

  SetNoShowThresholdEvent({required this.threshold});
}

