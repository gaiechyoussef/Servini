import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

class ReservationsGridSectionMobileSport extends StatelessWidget {
  final List<BookingSport> bookings;

  const ReservationsGridSectionMobileSport({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 8.h,
        ),
        child: ReservationsGridSportWidget(bookings: bookings),
      ),
    );
  }
}
