import 'package:flutter_bloc/flutter_bloc.dart';

import 'general_settings_event.dart';
import 'general_settings_state.dart';

class GeneralSettingsBloc
    extends Bloc<GeneralSettingsEvent, GeneralSettingsState> {
  GeneralSettingsBloc() : super(const GeneralSettingsState()) {
    on<ToggleReservationEvent>(_onToggleReservation);
    on<SetMinGuestsEvent>(_onSetMinGuests);
    on<SetMaxGuestsEvent>(_onSetMaxGuests);
    on<SelectDateOptionEvent>(_onSelectDateOption);
    on<SelectCustomDateEvent>(_onSelectCustomDate);
    on<SetDateRangeEvent>(_onSetDateRange);
  }

  void _onToggleReservation(
      ToggleReservationEvent event, Emitter<GeneralSettingsState> emit) {
    emit(state.copyWith(isReservationEnabled: event.isEnabled));
  }

  void _onSetMinGuests(
      SetMinGuestsEvent event, Emitter<GeneralSettingsState> emit) {
    final minGuests = event.minGuests;
    final maxGuests = state.maxGuests < minGuests ? minGuests : state.maxGuests;

    emit(state.copyWith(minGuests: minGuests, maxGuests: maxGuests));
  }

  void _onSetMaxGuests(
      SetMaxGuestsEvent event, Emitter<GeneralSettingsState> emit) {
    final maxGuests = event.maxGuests;
    final minGuests = state.minGuests > maxGuests ? maxGuests : state.minGuests;
    emit(state.copyWith(minGuests: minGuests, maxGuests: maxGuests));
  }

  void _onSelectDateOption(
      SelectDateOptionEvent event, Emitter<GeneralSettingsState> emit) {
    if (state.selectedDateOption == event.option) {
      emit(state.copyWith(
        selectedDateOption: null,
        localStartDate: null,
        localEndDate: null,
      ));
      return;
    }

    final today = _dateOnly(DateTime.now());
    DateTime? start;
    DateTime? end;

    switch (event.option) {
      case 'all':
        start = null;
        end = null;
        break;
      case 'D':
        start = today;
        end = today;
        break;
      case 'W':
        start = today;
        end = today.add(const Duration(days: 7));
        break;
      case '2W':
        start = today;
        end = today.add(const Duration(days: 14));
        break;
      case 'M':
        start = today;
        end = DateTime(today.year, today.month + 1, today.day);
        break;
      default:
        start = null;
        end = null;
    }

    emit(state.copyWith(
      selectedDateOption: event.option,
      localStartDate: start,
      localEndDate: end,
    ));
  }

  void _onSelectCustomDate(
      SelectCustomDateEvent event, Emitter<GeneralSettingsState> emit) {
    final isCurrentlyCustom = state.selectedDateOption == 'custom';

    if (isCurrentlyCustom) {
      emit(state.copyWith(
        selectedDateOption: null,
        localStartDate: null,
        localEndDate: null,
      ));
    } else {
      emit(state.copyWith(selectedDateOption: 'custom'));
    }
  }

  void _onSetDateRange(
      SetDateRangeEvent event, Emitter<GeneralSettingsState> emit) {
    emit(state.copyWith(
      localStartDate: event.startDate,
      localEndDate: event.endDate,
    ));
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}
