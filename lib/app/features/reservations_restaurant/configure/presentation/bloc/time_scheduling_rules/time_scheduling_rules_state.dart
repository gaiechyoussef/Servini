import 'package:equatable/equatable.dart';

import 'package:srp/app/features/reservations_restaurant/configure/domain/entities/configure_entries.dart';

class TimeSchedulingRulesState extends Equatable {
  final int maxDailyReservations;
  final bool isConsumerRequestHandlingEnabled;
  final List<TimeRuleEntry> consumerProfiles;
  final List<TimeRuleEntry> areas;

  const TimeSchedulingRulesState({
    this.maxDailyReservations = 0,
    this.isConsumerRequestHandlingEnabled = false,
    this.consumerProfiles = const <TimeRuleEntry>[],
    this.areas = const <TimeRuleEntry>[],
  });

  TimeSchedulingRulesState copyWith({
    int? maxDailyReservations,
    bool? isConsumerRequestHandlingEnabled,
    List<TimeRuleEntry>? consumerProfiles,
    List<TimeRuleEntry>? areas,
  }) {
    return TimeSchedulingRulesState(
      maxDailyReservations: maxDailyReservations ?? this.maxDailyReservations,
      isConsumerRequestHandlingEnabled: isConsumerRequestHandlingEnabled ??
          this.isConsumerRequestHandlingEnabled,
      consumerProfiles: consumerProfiles == null
          ? this.consumerProfiles
          : List.unmodifiable(consumerProfiles),
      areas: areas == null ? this.areas : List.unmodifiable(areas),
    );
  }

  @override
  List<Object?> get props => [
        maxDailyReservations,
        isConsumerRequestHandlingEnabled,
        consumerProfiles,
        areas,
      ];
}
