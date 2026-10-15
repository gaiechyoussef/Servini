import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class StoreManagementState extends Equatable {
  const StoreManagementState();

  @override
  List<Object?> get props => [];
}

class StoreManagementInitial extends StoreManagementState {
  const StoreManagementInitial();
}

class StoreManagementLoading extends StoreManagementState {
  const StoreManagementLoading();
}

class StoreManagementError extends StoreManagementState {
  final String message;

  const StoreManagementError(this.message);

  @override
  List<Object?> get props => [message];
}

class BusinessHoursState extends StoreManagementState {
  final bool generalHours;
  final bool hoursPerDay;
  final String? activeTimeField;
  final Map<String, bool> dayToggles;
  final Map<String, TimeOfDay> fromTimes;
  final Map<String, TimeOfDay> toTimes;
  final TimeOfDay generalFromTime;
  final TimeOfDay generalToTime;
  final int numberOfShifts;
  final Map<String, Map<int, TimeOfDay>> shiftFromTimes;
  final Map<String, Map<int, TimeOfDay>> shiftToTimes;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const BusinessHoursState({
    required this.generalHours,
    required this.hoursPerDay,
    this.activeTimeField,
    required this.dayToggles,
    required this.fromTimes,
    required this.toTimes,
    required this.generalFromTime,
    required this.generalToTime,
    required this.numberOfShifts,
    required this.shiftFromTimes,
    required this.shiftToTimes,
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  factory BusinessHoursState.initial() {
    const initialNumberOfShifts = 1;
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];

    final Map<String, Map<int, TimeOfDay>> initialShiftFromTimes = {};
    final Map<String, Map<int, TimeOfDay>> initialShiftToTimes = {};

    for (var day in days) {
      initialShiftFromTimes[day] = {
        0: const TimeOfDay(hour: 8, minute: 0),
      };
      initialShiftToTimes[day] = {
        0: const TimeOfDay(hour: 18, minute: 0),
      };
    }

    return BusinessHoursState(
      generalHours: true,
      hoursPerDay: true,
      activeTimeField: null,
      dayToggles: const {
        'Monday': true,
        'Tuesday': true,
        'Wednesday': true,
        'Thursday': true,
        'Friday': true,
        'Saturday': true,
        'Sunday': false,
      },
      fromTimes: const {
        'Monday': TimeOfDay(hour: 8, minute: 10),
        'Tuesday': TimeOfDay(hour: 8, minute: 10),
        'Wednesday': TimeOfDay(hour: 8, minute: 10),
        'Thursday': TimeOfDay(hour: 8, minute: 10),
        'Friday': TimeOfDay(hour: 6, minute: 10),
        'Saturday': TimeOfDay(hour: 8, minute: 10),
        'Sunday': TimeOfDay(hour: 8, minute: 10),
      },
      toTimes: const {
        'Monday': TimeOfDay(hour: 18, minute: 0),
        'Tuesday': TimeOfDay(hour: 18, minute: 0),
        'Wednesday': TimeOfDay(hour: 18, minute: 0),
        'Thursday': TimeOfDay(hour: 18, minute: 0),
        'Friday': TimeOfDay(hour: 18, minute: 0),
        'Saturday': TimeOfDay(hour: 18, minute: 0),
        'Sunday': TimeOfDay(hour: 18, minute: 0),
      },
      generalFromTime: const TimeOfDay(hour: 8, minute: 10),
      generalToTime: const TimeOfDay(hour: 18, minute: 0),
      numberOfShifts: initialNumberOfShifts,
      shiftFromTimes: initialShiftFromTimes,
      shiftToTimes: initialShiftToTimes,
      isLoading: false,
    );
  }

  BusinessHoursState copyWith({
    bool? generalHours,
    bool? hoursPerDay,
    String? activeTimeField,
    bool clearActiveTimeField = false,
    Map<String, bool>? dayToggles,
    Map<String, TimeOfDay>? fromTimes,
    Map<String, TimeOfDay>? toTimes,
    TimeOfDay? generalFromTime,
    TimeOfDay? generalToTime,
    int? numberOfShifts,
    Map<String, Map<int, TimeOfDay>>? shiftFromTimes,
    Map<String, Map<int, TimeOfDay>>? shiftToTimes,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccess = false,
  }) {
    return BusinessHoursState(
      generalHours: generalHours ?? this.generalHours,
      hoursPerDay: hoursPerDay ?? this.hoursPerDay,
      activeTimeField: clearActiveTimeField
          ? null
          : (activeTimeField ?? this.activeTimeField),
      dayToggles: dayToggles ?? this.dayToggles,
      fromTimes: fromTimes ?? this.fromTimes,
      toTimes: toTimes ?? this.toTimes,
      generalFromTime: generalFromTime ?? this.generalFromTime,
      generalToTime: generalToTime ?? this.generalToTime,
      numberOfShifts: numberOfShifts ?? this.numberOfShifts,
      shiftFromTimes: shiftFromTimes ?? this.shiftFromTimes,
      shiftToTimes: shiftToTimes ?? this.shiftToTimes,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props => [
        generalHours,
        hoursPerDay,
        activeTimeField,
        dayToggles,
        fromTimes,
        toTimes,
        generalFromTime,
        generalToTime,
        numberOfShifts,
        shiftFromTimes,
        shiftToTimes,
        isLoading,
        errorMessage,
        successMessage,
      ];
}
