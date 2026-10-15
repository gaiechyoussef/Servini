import 'package:equatable/equatable.dart';

class ZoneCapacityEntry extends Equatable {
  final String id;
  final String name;

  const ZoneCapacityEntry({
    required this.id,
    required this.name,
  });

  ZoneCapacityEntry copyWith({String? name}) {
    return ZoneCapacityEntry(
      id: id,
      name: name ?? this.name,
    );
  }

  @override
  List<Object?> get props => [id, name];
}

class TimeRuleEntry extends Equatable {
  final String id;
  final String value;

  const TimeRuleEntry({
    required this.id,
    required this.value,
  });

  TimeRuleEntry copyWith({String? value}) {
    return TimeRuleEntry(
      id: id,
      value: value ?? this.value,
    );
  }

  @override
  List<Object?> get props => [id, value];
}
