import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

part 'details_book_event.dart';
part 'details_book_state.dart';

class DetailsBookBloc extends Bloc<DetailsBookEvent, DetailsBookState> {
  DetailsBookBloc() : super(const DetailsBookState()) {
    on<RequestEditBooking>(_onRequestEditBooking);
    on<ClearEditRequest>(_onClearEditRequest);
  }

  void _onRequestEditBooking(
    RequestEditBooking event,
    Emitter<DetailsBookState> emit,
  ) {
    emit(
      state.copyWith(
        shouldOpenEditDialog: true,
        bookingToEdit: event.booking,
      ),
    );
  }

  void _onClearEditRequest(
    ClearEditRequest event,
    Emitter<DetailsBookState> emit,
  ) {
    emit(
      state.copyWith(
        shouldOpenEditDialog: false,
        clearBooking: true,
      ),
    );
  }
}

