import 'package:flutter_bloc/flutter_bloc.dart';

import 'details_book_event.dart';
import 'details_book_state.dart';

export 'details_book_event.dart';
export 'details_book_state.dart';

class DetailsBookBloc extends Bloc<DetailsBookEvent, DetailsBookState> {
  DetailsBookBloc() : super(const DetailsBookState()) {
    on<RequestEditBooking>(_onRequestEditBooking);
    on<ClearEditRequest>(_onClearEditRequest);
  }

  void _onRequestEditBooking(
      RequestEditBooking event, Emitter<DetailsBookState> emit) {
    emit(state.copyWith(
      shouldOpenEditDialog: true,
      bookingToEdit: event.booking,
    ));
  }

  void _onClearEditRequest(
      ClearEditRequest event, Emitter<DetailsBookState> emit) {
    emit(state.copyWith(
      shouldOpenEditDialog: false,
      clearBooking: true,
    ));
  }
}
