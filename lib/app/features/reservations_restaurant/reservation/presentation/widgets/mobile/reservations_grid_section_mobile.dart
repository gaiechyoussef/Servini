import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

class ReservationsGridSectionMobile extends StatelessWidget {
  final List<Booking> bookings;

  const ReservationsGridSectionMobile({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(
          top: 8.h,
          left: 16.w,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return ReservationsGridWidget(bookings: bookings);
          },
        ),
      ),
    );
  }
}
