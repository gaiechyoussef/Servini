import 'dart:ui';
import 'package:flutter_svg/svg.dart';

class Booking {
  final String name;
  final String time;
  final int phone;
  final String status;
  final int current;
  final int total;
  final Color statusColor;
  final SvgPicture statusIconCard;
  final DateTime date;
  final String consumerProfile;
  final String area;
  final String occasion;
  final String specialRequest;
  final List<String> participants;
  final String tableNumber;
  final int numberOfGuests;

  Booking({
    required this.name,
    required this.time,
    required this.phone,
    required this.status,
    required this.current,
    required this.total,
    required this.statusColor,
    required this.statusIconCard,
    required this.date,
    required this.consumerProfile,
    required this.area,
    required this.occasion,
    required this.specialRequest,
    required this.participants,
    required this.tableNumber,
    required this.numberOfGuests,
  });
}
