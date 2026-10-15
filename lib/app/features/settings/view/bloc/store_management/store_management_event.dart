import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class StoreManagementEvent extends Equatable {
  const StoreManagementEvent();

  @override
  List<Object?> get props => [];
}

class FetchStoreDetailsEvent extends StoreManagementEvent {
  const FetchStoreDetailsEvent();
}

class ToggleGeneralHoursEvent extends StoreManagementEvent {
  final bool value;

  const ToggleGeneralHoursEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleHoursPerDayEvent extends StoreManagementEvent {
  final bool value;

  const ToggleHoursPerDayEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class ToggleDayEvent extends StoreManagementEvent {
  final String day;
  final bool value;

  const ToggleDayEvent(this.day, this.value);

  @override
  List<Object?> get props => [day, value];
}

class SetActiveTimeFieldEvent extends StoreManagementEvent {
  final String? fieldKey;

  const SetActiveTimeFieldEvent(this.fieldKey);

  @override
  List<Object?> get props => [fieldKey];
}

class UpdateTimeEvent extends StoreManagementEvent {
  final String day;
  final bool isFrom;
  final TimeOfDay time;

  const UpdateTimeEvent({
    required this.day,
    required this.isFrom,
    required this.time,
  });

  @override
  List<Object?> get props => [day, isFrom, time];
}

class UpdateShiftTimeEvent extends StoreManagementEvent {
  final String day;
  final int shiftIndex;
  final bool isFrom;
  final TimeOfDay time;

  const UpdateShiftTimeEvent({
    required this.day,
    required this.shiftIndex,
    required this.isFrom,
    required this.time,
  });

  @override
  List<Object?> get props => [day, shiftIndex, isFrom, time];
}

class UpdateNumberOfShiftsEvent extends StoreManagementEvent {
  final int numberOfShifts;

  const UpdateNumberOfShiftsEvent(this.numberOfShifts);

  @override
  List<Object?> get props => [numberOfShifts];
}

class ShowTimePickerEvent extends StoreManagementEvent {
  final BuildContext context;
  final TimeOfDay time;
  final bool isFrom;
  final String day;
  final String fieldKey;
  final GlobalKey fieldGlobalKey;
  final int? shiftIndex;

  const ShowTimePickerEvent({
    required this.context,
    required this.time,
    required this.isFrom,
    required this.day,
    required this.fieldKey,
    required this.fieldGlobalKey,
    this.shiftIndex,
  });

  @override
  List<Object?> get props =>
      [context, time, isFrom, day, fieldKey, fieldGlobalKey, shiftIndex];
}

class SaveBusinessHoursEvent extends StoreManagementEvent {
  const SaveBusinessHoursEvent();
}

class CancelBusinessHoursEvent extends StoreManagementEvent {
  const CancelBusinessHoursEvent();
}

class UpdateStoreInformationEvent extends StoreManagementEvent {
  const UpdateStoreInformationEvent();
}
