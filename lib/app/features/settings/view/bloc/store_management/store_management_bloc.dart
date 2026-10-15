import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/domain/entities/time_picker_dropdown_position.dart';
import 'package:srp/app/features/settings/domain/use_cases/fetch_store_details_usecase.dart';
import 'package:srp/app/features/settings/domain/use_cases/update_store_basic_informations_usecase.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_state.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/config/utils/snack_bar_utils.dart';
import 'package:srp/core/singletons/store_manager.dart';
import 'package:srp/core/widgets/time_picker_overlay_widget.dart';

class StoreManagementBloc
    extends Bloc<StoreManagementEvent, StoreManagementState> {
  final FetchStoreDetailsUseCase fetchStoreDetailsUseCase;
  final UpdateStoreBasicInformationsUsecase updateStoreBasicInformationsUsecase;

  /// TextEditingControllers
  final TextEditingController businessNameTextEditingController =
      TextEditingController();
  final TextEditingController businessDescriptionTextEditingControllre =
      TextEditingController();
  final TextEditingController businessCategoryTextEditingController =
      TextEditingController();
  final TextEditingController businessEmailAddressTextEditingController =
      TextEditingController();
  final TextEditingController businessPhoneNumberTextEditingController =
      TextEditingController();
  final TextEditingController businessLocationAddressTextEditingController =
      TextEditingController();
  final TextEditingController businessLocationCityTextEditingController =
      TextEditingController();
  final TextEditingController businessLocationStateTextEditingController =
      TextEditingController();
  final TextEditingController businessLocationZipCodeTextEditingController =
      TextEditingController();
  final TextEditingController dailyTextEditingController =
      TextEditingController();
  final TextEditingController numberOfShiftsPerDayTextEditingController =
      TextEditingController();

  /// FocusNodes
  final FocusNode dailyFocusNode = FocusNode();
  final FocusNode businessNameFocusNode = FocusNode();
  final FocusNode businessCategoryFocusNode = FocusNode();
  final FocusNode businessPhoneNumberFocusNode = FocusNode();
  final FocusNode businessDescriptionFocusNode = FocusNode();
  final FocusNode businessLocationCityFocusNode = FocusNode();
  final FocusNode businessEmailAddressFocusNode = FocusNode();
  final FocusNode numberOfShiftsPerDayFocusNode = FocusNode();
  final FocusNode businessLocationStateFocusNode = FocusNode();
  final FocusNode businessLocationZipCodeFocusNode = FocusNode();
  final FocusNode businessLocationAddressFocusNode = FocusNode();

  /// Time picker overlay management
  OverlayEntry? _overlayEntry;
  final Map<String, GlobalKey> timeFieldKeys = {};

  StoreManagementBloc({
    required this.fetchStoreDetailsUseCase,
    required this.updateStoreBasicInformationsUsecase,
  }) : super(BusinessHoursState.initial()) {
    on<FetchStoreDetailsEvent>(_onFetchStoreDetails);
    on<UpdateStoreInformationEvent>(_onUpdateStoreInformation);
    on<ToggleGeneralHoursEvent>(_onToggleGeneralHours);
    on<ToggleHoursPerDayEvent>(_onToggleHoursPerDay);
    on<ToggleDayEvent>(_onToggleDay);
    on<SetActiveTimeFieldEvent>(_onSetActiveTimeField);
    on<UpdateTimeEvent>(_onUpdateTime);
    on<SaveBusinessHoursEvent>(_onSaveBusinessHours);
    on<CancelBusinessHoursEvent>(_onCancelBusinessHours);
    on<ShowTimePickerEvent>(_onShowTimePicker);
    on<UpdateNumberOfShiftsEvent>(_onUpdateNumberOfShifts);
    on<UpdateShiftTimeEvent>(_onUpdateShiftTime);
  }

  Future<void> _onFetchStoreDetails(
    FetchStoreDetailsEvent event,
    Emitter<StoreManagementState> emit,
  ) async {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(isLoading: true, clearError: true));
    } else {
      emit(const StoreManagementLoading());
    }

    try {
      const String query = '''
        query GetManyStoreList(\$input: GetManyInput!) {
          getManyStoreList(input: \$input) {
            data {
              id
              storeName
              category
              description
              socialMedia {
                youtubeUrl
                twitterUrl
                instagramUrl
                facebookUrl
              }
              email
              address
              businessZipCode
              businessCity
              businessCountry
              phoneNumber
            }
          }
        }
      ''';

      final params = FetchStoreDetailsParams(
        query: query,
        variables: {'input': {}},
      );

      final result = await fetchStoreDetailsUseCase(params);

      result.fold(
        (failure) {
          final currentState = state is BusinessHoursState
              ? state as BusinessHoursState
              : BusinessHoursState.initial();

          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );

          emit(currentState.copyWith(
            isLoading: false,
            errorMessage: failure.message,
          ));
        },
        (storeData) {
          // Populate text controllers with API data
          businessNameTextEditingController.text = storeData.storeName ?? '';
          businessCategoryTextEditingController.text = storeData.category ?? '';
          businessDescriptionTextEditingControllre.text =
              storeData.description ?? '';
          businessEmailAddressTextEditingController.text =
              storeData.email ?? '';
          businessPhoneNumberTextEditingController.text =
              storeData.phoneNumber ?? '';
          businessLocationAddressTextEditingController.text =
              storeData.address ?? '';
          businessLocationCityTextEditingController.text = storeData.city ?? '';
          businessLocationStateTextEditingController.text =
              storeData.state ?? '';
          businessLocationZipCodeTextEditingController.text =
              storeData.zipCode ?? '';

          final currentState = state is BusinessHoursState
              ? state as BusinessHoursState
              : BusinessHoursState.initial();

          emit(currentState.copyWith(isLoading: false, clearError: true));
        },
      );
    } catch (e) {
      final errorMessage = 'Unexpected error: ${e.toString()}';

      final currentState = state is BusinessHoursState
          ? state as BusinessHoursState
          : BusinessHoursState.initial();

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      emit(currentState.copyWith(
        isLoading: false,
        errorMessage: errorMessage,
      ));
    }
  }

  Future<void> _onUpdateStoreInformation(
    UpdateStoreInformationEvent event,
    Emitter<StoreManagementState> emit,
  ) async {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(isLoading: true, clearError: true));

      try {
        const String mutation = '''
          mutation UpdateStore(\$input: UpdateStoreInput!) {
            updateStore(input: \$input) {
              id
            }
          }
        ''';

        final params = UpdateStoreBasicInformationsParams(
          mutation: mutation,
          variables: {
            'input': {
              'storeName': businessNameTextEditingController.text.trim(),
              'phoneNumber':
                  businessPhoneNumberTextEditingController.text.trim(),
              'email': businessEmailAddressTextEditingController.text.trim(),
              'address':
                  businessLocationAddressTextEditingController.text.trim(),
            }
          },
        );

        final result = await updateStoreBasicInformationsUsecase(params);

        result.fold(
          (failure) {
            showSnackBar(
              message: failure.message,
              type: SnackBarType.error,
            );

            emit(currentState.copyWith(
              isLoading: false,
              errorMessage: failure.message,
            ));
          },
          (_) {
            // Update singleton
            StoreManager.instance.storeName =
                businessNameTextEditingController.text.trim();
            StoreManager.instance.storeAddress =
                businessLocationAddressTextEditingController.text.trim();
            StoreManager.instance.phoneNumber =
                businessPhoneNumberTextEditingController.text.trim();

            showSnackBar(
              message: 'Store information updated successfully',
              type: SnackBarType.success,
            );

            emit(currentState.copyWith(
              isLoading: false,
              clearError: true,
              successMessage: 'Store information updated successfully',
            ));
          },
        );
      } catch (e) {
        final errorMessage = 'Unexpected error: ${e.toString()}';

        showSnackBar(
          message: errorMessage,
          type: SnackBarType.error,
        );

        emit(currentState.copyWith(
          isLoading: false,
          errorMessage: errorMessage,
        ));
      }
    }
  }

  void _onUpdateNumberOfShifts(
    UpdateNumberOfShiftsEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      final newNumberOfShifts = event.numberOfShifts;

      if (newNumberOfShifts < 1 || newNumberOfShifts > 10) {
        return;
      }

      timeFieldKeys.clear();
      removeOverlay();

      final days = currentState.dayToggles.keys.toList();
      final Map<String, Map<int, TimeOfDay>> newShiftFromTimes = {};
      final Map<String, Map<int, TimeOfDay>> newShiftToTimes = {};

      for (var day in days) {
        newShiftFromTimes[day] = {};
        newShiftToTimes[day] = {};

        for (int i = 0; i < newNumberOfShifts; i++) {
          if (i < currentState.numberOfShifts) {
            newShiftFromTimes[day]![i] = currentState.shiftFromTimes[day]?[i] ??
                const TimeOfDay(hour: 8, minute: 0);
            newShiftToTimes[day]![i] = currentState.shiftToTimes[day]?[i] ??
                const TimeOfDay(hour: 18, minute: 0);
          } else {
            final startHour = 8 + (i * 4);
            final endHour = startHour + 4;

            newShiftFromTimes[day]![i] = TimeOfDay(
              hour: startHour < 24 ? startHour : 8,
              minute: 0,
            );
            newShiftToTimes[day]![i] = TimeOfDay(
              hour: endHour < 24 ? endHour : 18,
              minute: 0,
            );
          }
        }
      }

      emit(currentState.copyWith(
        numberOfShifts: newNumberOfShifts,
        shiftFromTimes: newShiftFromTimes,
        shiftToTimes: newShiftToTimes,
        clearActiveTimeField: true,
      ));
    }
  }

  void _onUpdateShiftTime(
    UpdateShiftTimeEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;

      if (event.isFrom) {
        final updatedShiftFromTimes =
            Map<String, Map<int, TimeOfDay>>.from(currentState.shiftFromTimes);

        if (updatedShiftFromTimes[event.day] == null) {
          updatedShiftFromTimes[event.day] = {};
        }

        updatedShiftFromTimes[event.day]![event.shiftIndex] = event.time;

        emit(currentState.copyWith(
          shiftFromTimes: updatedShiftFromTimes,
          clearActiveTimeField: true,
        ));
      } else {
        final updatedShiftToTimes =
            Map<String, Map<int, TimeOfDay>>.from(currentState.shiftToTimes);

        if (updatedShiftToTimes[event.day] == null) {
          updatedShiftToTimes[event.day] = {};
        }

        updatedShiftToTimes[event.day]![event.shiftIndex] = event.time;

        emit(currentState.copyWith(
          shiftToTimes: updatedShiftToTimes,
          clearActiveTimeField: true,
        ));
      }
    }
  }

  void _onToggleGeneralHours(
    ToggleGeneralHoursEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(generalHours: event.value));
    }
  }

  void _onToggleHoursPerDay(
    ToggleHoursPerDayEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(hoursPerDay: event.value));
    }
  }

  void _onToggleDay(
    ToggleDayEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      final updatedToggles = Map<String, bool>.from(currentState.dayToggles);
      updatedToggles[event.day] = event.value;
      emit(currentState.copyWith(dayToggles: updatedToggles));
    }
  }

  void _onSetActiveTimeField(
    SetActiveTimeFieldEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(
        activeTimeField: event.fieldKey,
        clearActiveTimeField: event.fieldKey == null,
      ));
    }
  }

  void _onUpdateTime(
    UpdateTimeEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;

      if (event.day == 'general') {
        _updateGeneralTime(event, currentState, emit);
      } else {
        _updateSpecificDayTime(event, currentState, emit);
      }
    }
  }

  void _updateGeneralTime(
    UpdateTimeEvent event,
    BusinessHoursState currentState,
    Emitter<StoreManagementState> emit,
  ) {
    if (event.isFrom) {
      final updatedFromTimes =
          Map<String, TimeOfDay>.from(currentState.fromTimes);
      currentState.dayToggles.forEach((dayName, enabled) {
        if (enabled) {
          updatedFromTimes[dayName] = event.time;
        }
      });
      emit(currentState.copyWith(
        generalFromTime: event.time,
        fromTimes: updatedFromTimes,
        clearActiveTimeField: true,
      ));
    } else {
      final updatedToTimes = Map<String, TimeOfDay>.from(currentState.toTimes);
      currentState.dayToggles.forEach((dayName, enabled) {
        if (enabled) {
          updatedToTimes[dayName] = event.time;
        }
      });
      emit(currentState.copyWith(
        generalToTime: event.time,
        toTimes: updatedToTimes,
        clearActiveTimeField: true,
      ));
    }
  }

  void _updateSpecificDayTime(
    UpdateTimeEvent event,
    BusinessHoursState currentState,
    Emitter<StoreManagementState> emit,
  ) {
    if (event.isFrom) {
      final updatedFromTimes =
          Map<String, TimeOfDay>.from(currentState.fromTimes);
      updatedFromTimes[event.day] = event.time;
      emit(currentState.copyWith(
        fromTimes: updatedFromTimes,
        clearActiveTimeField: true,
      ));
    } else {
      final updatedToTimes = Map<String, TimeOfDay>.from(currentState.toTimes);
      updatedToTimes[event.day] = event.time;
      emit(currentState.copyWith(
        toTimes: updatedToTimes,
        clearActiveTimeField: true,
      ));
    }
  }

  void _onSaveBusinessHours(
    SaveBusinessHoursEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    if (state is BusinessHoursState) {
      final currentState = state as BusinessHoursState;
      emit(currentState.copyWith(clearActiveTimeField: true));
    }
  }

  void _onCancelBusinessHours(
    CancelBusinessHoursEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    removeOverlay();
    emit(BusinessHoursState.initial());
  }

  void _onShowTimePicker(
    ShowTimePickerEvent event,
    Emitter<StoreManagementState> emit,
  ) {
    _showTimeDropdown(
      event.context,
      event.time,
      event.isFrom,
      event.day,
      event.fieldKey,
      event.fieldGlobalKey,
      event.shiftIndex,
    );
  }

  void _showTimeDropdown(
    BuildContext context,
    TimeOfDay initialTime,
    bool isFrom,
    String day,
    String fieldKey,
    GlobalKey fieldGlobalKey,
    int? shiftIndex,
  ) {
    removeOverlay();

    final position = _calculateDropdownPosition(context, fieldGlobalKey);
    if (position == null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => TimePickerOverlay(
        position: position,
        initialTime: initialTime,
        onDismiss: () => add(const SetActiveTimeFieldEvent(null)),
        onTimeSelected: (time) {
          if (shiftIndex != null) {
            add(UpdateShiftTimeEvent(
              day: day,
              shiftIndex: shiftIndex,
              isFrom: isFrom,
              time: time,
            ));
          } else {
            add(UpdateTimeEvent(day: day, isFrom: isFrom, time: time));
          }
        },
        context: context,
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  DropdownPosition? _calculateDropdownPosition(
    BuildContext context,
    GlobalKey fieldGlobalKey,
  ) {
    final mediaQuery = MediaQuery.of(context);
    final screenSize = mediaQuery.size;
    final screenPadding = mediaQuery.padding;

    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final renderBox =
        fieldGlobalKey.currentContext?.findRenderObject() as RenderBox?;

    if (renderBox == null) return null;

    final fieldOffset = renderBox.localToGlobal(Offset.zero, ancestor: overlay);
    final fieldSize = renderBox.size;

    double dropdownWidth = 160.w;
    const double dropdownHeight = 200.0;
    const double spacing = 4.0;

    double left = fieldOffset.dx + (fieldSize.width / 2) - (dropdownWidth / 2);
    double top = fieldOffset.dy + fieldSize.height;

    if (left + dropdownWidth > screenSize.width - 16) {
      left = screenSize.width - dropdownWidth - 16;
    }
    if (left < 16) {
      left = 16;
    }

    final availableSpaceBelow = screenSize.height - screenPadding.bottom - top;
    final availableSpaceAbove = fieldOffset.dy - screenPadding.top;

    if (availableSpaceBelow < dropdownHeight &&
        availableSpaceAbove > dropdownHeight) {
      top = fieldOffset.dy - dropdownHeight - spacing;
    } else if (availableSpaceBelow < dropdownHeight) {
      top = screenSize.height - screenPadding.bottom - dropdownHeight - 16;
    }

    return DropdownPosition(left: left, top: top, width: dropdownWidth);
  }

  void removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Future<void> close() {
    removeOverlay();

    businessNameTextEditingController.dispose();
    businessDescriptionTextEditingControllre.dispose();
    businessCategoryTextEditingController.dispose();
    businessEmailAddressTextEditingController.dispose();
    businessPhoneNumberTextEditingController.dispose();
    businessLocationAddressTextEditingController.dispose();
    businessLocationCityTextEditingController.dispose();
    businessLocationStateTextEditingController.dispose();
    businessLocationZipCodeTextEditingController.dispose();
    dailyTextEditingController.dispose();
    numberOfShiftsPerDayTextEditingController.dispose();

    dailyFocusNode.dispose();
    businessNameFocusNode.dispose();
    businessCategoryFocusNode.dispose();
    businessPhoneNumberFocusNode.dispose();
    businessDescriptionFocusNode.dispose();
    businessLocationCityFocusNode.dispose();
    businessEmailAddressFocusNode.dispose();
    businessLocationStateFocusNode.dispose();
    businessLocationZipCodeFocusNode.dispose();
    businessLocationAddressFocusNode.dispose();
    numberOfShiftsPerDayFocusNode.dispose();
    return super.close();
  }
}
