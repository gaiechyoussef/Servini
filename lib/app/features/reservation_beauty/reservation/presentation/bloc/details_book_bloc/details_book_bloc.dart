import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/generated/l10n.dart';

part 'details_book_event.dart';
part 'details_book_state.dart';

class DetailsBookBloc extends Bloc<DetailsBookEvent, DetailsBookState> {
  DetailsBookBloc() : super(const DetailsBookState()) {
    on<RequestDetailsEdit>(_onRequestEdit);
    on<ResetDetailsBookSignals>(_onResetSignals);
  }

  final NumberFormat currencyFormatter =
      NumberFormat.currency(locale: 'fr', symbol: ' DT', decimalDigits: 0);

  String formatFullDate(DateTime date, String locale) {
    return DateFormat('EEEE d MMMM yyyy', locale).format(date);
  }

  String formatTimeRange(DateTime start, DateTime end) {
    final formatter = DateFormat('HH:mm');
    return '${formatter.format(start)} - ${formatter.format(end)}';
  }

  String formatDuration(int minutes) {
    if (minutes <= 0) return '-';
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (hours == 0) {
      return '$remainingMinutes min';
    } else if (remainingMinutes == 0) {
      return '${hours}h';
    }
    return '${hours}h ${remainingMinutes}m';
  }

  List<ServiceDetailViewData> generateServiceDetails(
    BookingEst booking, {
    String? locale,
  }) {
    final services = booking.servicesStaff;
    if (services.isEmpty) {
      return [
        ServiceDetailViewData(
          type: Localized.current.service,
          name: '-',
          staff: '-',
          duration: '-',
          start: '-',
          end: '-',
          unitPrice: currencyFormatter.format(booking.totalPrice),
          quantity: '1',
          price: currencyFormatter.format(booking.totalPrice),
        ),
      ];
    }

    final totalDuration =
        booking.endTime.difference(booking.startTime).inMinutes;
    final count = services.length;
    final baseDuration = count == 0 ? totalDuration : totalDuration ~/ count;
    final remainder = count == 0 ? 0 : totalDuration % count;
    final unitPrice =
        count == 0 ? booking.totalPrice : booking.totalPrice / count;

    final List<ServiceDetailViewData> details = [];
    var cursor = booking.startTime;

    for (int i = 0; i < services.length; i++) {
      final durationMinutes = baseDuration + (i < remainder ? 1 : 0);
      final endTime = cursor.add(Duration(minutes: durationMinutes));

      details.add(
        ServiceDetailViewData(
          type: Localized.current.service,
          name: services[i].service,
          staff: services[i].staff,
          duration: formatDuration(durationMinutes),
          start: DateFormat('HH:mm', locale).format(cursor),
          end: DateFormat('HH:mm', locale).format(endTime),
          unitPrice: currencyFormatter.format(unitPrice),
          quantity: '1',
          price: currencyFormatter.format(unitPrice),
        ),
      );

      cursor = endTime;
    }

    return details;
  }

  void _onRequestEdit(
    RequestDetailsEdit event,
    Emitter<DetailsBookState> emit,
  ) {
    emit(
      state.copyWith(
        shouldOpenEditDialog: true,
        selectedBooking: event.booking,
      ),
    );
    emit(state.copyWith(shouldOpenEditDialog: false));
  }

  void _onResetSignals(
    ResetDetailsBookSignals event,
    Emitter<DetailsBookState> emit,
  ) {
    emit(const DetailsBookState());
  }
}

class ServiceDetailViewData {
  final String type;
  final String name;
  final String staff;
  final String duration;
  final String start;
  final String end;
  final String unitPrice;
  final String quantity;
  final String price;

  const ServiceDetailViewData({
    required this.type,
    required this.name,
    required this.staff,
    required this.duration,
    required this.start,
    required this.end,
    required this.unitPrice,
    required this.quantity,
    required this.price,
  });
}
