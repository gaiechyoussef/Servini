import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BookingEst {
  final String name;
  final int phone;
  final String status;
  final int totalPrice;
  final int avance;
  final int rest;
  final Color statusColor;
  final SvgPicture statusIconCard;
  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final String specialRequest;
  final List<ServiceStaff> servicesStaff;

  BookingEst({
    required this.totalPrice,
    required this.avance,
    required this.rest,
    required this.startTime,
    required this.endTime,
    required this.name,
    required this.phone,
    required this.status,
    required this.statusColor,
    required this.statusIconCard,
    required this.date,
    required this.specialRequest,
    required this.servicesStaff,
  });

  String get formattedDuration {
    final durationInMinutes = endTime.difference(startTime).inMinutes;
    return '$durationInMinutes min';
  }

  TimeOfDay get duration {
    final difference = endTime.difference(startTime);
    return TimeOfDay(
      hour: difference.inHours,
      minute: difference.inMinutes.remainder(60),
    );
  }
}

class ServiceStaff {
  final String service;
  final String staff;

  ServiceStaff({
    required this.service,
    required this.staff,
  });
}
