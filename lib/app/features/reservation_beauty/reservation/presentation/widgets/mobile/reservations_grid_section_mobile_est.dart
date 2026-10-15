import 'package:flutter/material.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';


class ReservationsGridSectionMobileEst extends StatelessWidget {
  final List<BookingEst> bookings;

  const ReservationsGridSectionMobileEst({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ReservationsGridEsthetiqueWidget(
        bookings: bookings,
        singleColumn: true,
      ),
    );
  }
}

