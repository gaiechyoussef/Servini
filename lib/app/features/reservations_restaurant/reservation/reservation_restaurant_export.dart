export 'domain/entities/booking_data.dart';
export 'domain/entities/booking_entity.dart';
export 'domain/entities/status_entity.dart';

export 'presentation/blocs/add_book_bloc/add_book_bloc.dart'
    hide
        PhoneChanged,
        ConsumerProfileChanged,
        AreaChanged,
        TableNumberChanged,
        NumberOfGuestsChanged,
        SpecialRequestChanged;

export 'presentation/blocs/details_book_bloc/details_book_bloc.dart';
export 'presentation/blocs/details_book_bloc/details_book_event.dart';
export 'presentation/blocs/details_book_bloc/details_book_state.dart';

export 'presentation/blocs/edit_book_bloc/reservation_edit_bloc.dart'
    show
        ReservationEditBloc,
        ReservationEditEvent,
        ReservationEditState,
        StartEditingReservation,
        NameChanged,
        PhoneChanged,
        ConsumerProfileChanged,
        AreaChanged,
        TableNumberChanged,
        OccasionChanged,
        NumberOfGuestsChanged,
        SpecialRequestChanged,
        AddParticipant,
        RemoveParticipant,
        UpdateParticipants,
        StartAddParticipant,
        CancelAddParticipant,
        ReservationEditInitial,
        ReservationEditReady;

export 'presentation/blocs/home_book_bloc/reservation_list_bloc.dart'
    show
        ReservationListBloc,
        ReservationListEvent,
        LoadReservations,
        FilterReservation,
        FilterByDate,
        ApplyCombinedFilters,
        ResetAllFilters,
        ToggleQuickStats,
        UpdateBooking,
        ToggleDateExpansion,
        ReservationListState,
        ReservationListInitial,
        ReservationListLoaded;

export 'presentation/screens/mobile/add_book_mobile.dart';
export 'presentation/screens/mobile/details_book_mobile.dart';
export 'presentation/screens/mobile/edit_reservation_mobile.dart';
export 'presentation/screens/mobile/filtre_mobile.dart';
export 'presentation/screens/mobile/mobile_layout.dart';

export 'presentation/screens/tablet/add_book_tablet.dart';
export 'presentation/screens/tablet/details_book_tablet.dart';
export 'presentation/screens/tablet/edit_reservation_tablet.dart';
export 'presentation/screens/tablet/tablet_layout.dart';

export 'presentation/view/main_reservation_screen.dart';

export 'presentation/widgets/common/custom_date_picker_dialog.dart';
export 'presentation/widgets/common/date_filter_section.dart';
export 'presentation/widgets/common/drowdown_field.dart';
export 'presentation/widgets/common/radio_option_widget.dart';
export 'presentation/widgets/common/reservation_card.dart';
export 'presentation/widgets/common/status_filtre_common.dart';
export 'presentation/widgets/common/time_picker_widget.dart';

export 'presentation/widgets/mobile/add_book_form_mobile.dart';
export 'presentation/widgets/mobile/add_participant_row_mobile.dart';
export 'presentation/widgets/mobile/add_reservation_button_mobile.dart';
export 'presentation/widgets/mobile/date_filter_section_mobile.dart';
export 'presentation/widgets/mobile/details_book_details_list.dart';
export 'presentation/widgets/mobile/details_book_header.dart';
export 'presentation/widgets/mobile/details_book_occasion_section.dart';
export 'presentation/widgets/mobile/details_book_special_request_section.dart';
export 'presentation/widgets/mobile/edit_reservation_form_mobile.dart';
export 'presentation/widgets/mobile/filtre_drag_handle_mobile.dart';
export 'presentation/widgets/mobile/filtre_section_mobile.dart';
export 'presentation/widgets/mobile/participants_list_mobile.dart';
export 'presentation/widgets/mobile/reservation_header_mobile.dart';
export 'presentation/widgets/mobile/reservations_grid_section_mobile.dart';
export 'presentation/widgets/mobile/show_results_button_mobile.dart';
export 'presentation/widgets/mobile/status_filter_section_mobile.dart';

export 'presentation/widgets/modals/add_book_dialog.dart';
export 'presentation/widgets/modals/details_book_tablet_dialog.dart';
export 'presentation/widgets/modals/edit_reservation_mobile_dialog.dart';
export 'presentation/widgets/modals/edit_reservation_tablet_dialog.dart';
export 'presentation/widgets/modals/filtre_mobile_bottom_sheet.dart';
export 'presentation/widgets/modals/success_dialog.dart';

export 'presentation/widgets/tablet/add_book_form_tablet.dart';
export 'presentation/widgets/tablet/add_participant_row_tablet.dart';
export 'presentation/widgets/tablet/build_stat_card.dart';
export 'presentation/widgets/tablet/build_status_chip.dart';
export 'presentation/widgets/tablet/details_book_details_grid_tablet.dart';
export 'presentation/widgets/tablet/details_book_header_tablet.dart';
export 'presentation/widgets/tablet/details_book_participants_tablet.dart';
export 'presentation/widgets/tablet/edit_reservation_form_tablet.dart';
export 'presentation/widgets/tablet/edit_reservation_header.dart';
export 'presentation/widgets/tablet/participants_list_tablet.dart';
