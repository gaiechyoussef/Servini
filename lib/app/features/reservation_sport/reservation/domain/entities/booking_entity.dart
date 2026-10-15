import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class BookingSport {
  final String name;
  final int phone;
  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final int participants;
  final int paid;
  final int total;
  final int advance;
  final int rest;
  final String terrain;
  final String status;
  final Color statusColor;
  final SvgPicture statusIconCard;
  final List<String> participantsList;

  BookingSport({
    required this.name,
    required this.phone,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.participants,
    required this.paid,
    required this.total,
    required this.advance,
    required this.rest,
    required this.terrain,
    required this.status,
    required this.statusColor,
    required this.statusIconCard,
    required this.participantsList,
  });

  String get formattedDuration {
    final durationInMinutes = endTime.difference(startTime).inMinutes;
    return '$durationInMinutes min';
  }

  String get formattedStartEnd {
    final formatter = DateFormat('hh:mm');
    return '${formatter.format(startTime)} - ${formatter.format(endTime)}';
  }
}
