import 'package:flutter_bloc/flutter_bloc.dart';

import 'cancellation_policies_event.dart';
import 'cancellation_policies_state.dart';

class CancellationPoliciesBloc
    extends Bloc<CancellationPoliciesEvent, CancellationPoliciesState> {
  CancellationPoliciesBloc() : super(const CancellationPoliciesState()) {
    on<ToggleAutoBlacklistEvent>(_onToggleAutoBlacklist);
    on<SetNoShowThresholdEvent>(_onSetNoShowThreshold);
  }

  void _onToggleAutoBlacklist(
      ToggleAutoBlacklistEvent event, Emitter<CancellationPoliciesState> emit) {
    emit(state.copyWith(isAutoBlacklistEnabled: event.isEnabled));
  }

  void _onSetNoShowThreshold(
      SetNoShowThresholdEvent event, Emitter<CancellationPoliciesState> emit) {
    emit(state.copyWith(noShowThreshold: event.threshold));
  }
}

