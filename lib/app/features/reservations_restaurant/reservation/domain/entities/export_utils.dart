import 'dart:io';
import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';

import 'booking_data.dart';
import 'status_entity.dart';

/// Build the Excel workbook with one 'Reservation Stats' sheet and one
/// 'Reservations' sheet. This ensures statistics are added exactly once.
Excel _buildReservationWorkbook() {
  final stats = computeReservationStats();
  final excel = Excel.createExcel();

  // Stats sheet
  const statsSheetName = 'Reservation Stats';
  final statsSheet = excel[statsSheetName];
  statsSheet.appendRow(['Metric', 'Value']);
  statsSheet.appendRow(['Total Reservations', stats.totalReservations]);
  statsSheet.appendRow(['Total Guests', stats.totalGuests]);
  statsSheet.appendRow([]);
  statsSheet.appendRow(['Status', 'Reservations Count', 'Guests Count']);
  for (final s in ReservationStatus.values) {
    final count = stats.countsByStatus[s] ?? 0;
    final guests = stats.guestsByStatus[s] ?? 0;
    statsSheet.appendRow([s.name, count, guests]);
  }

  // Reservations sheet
  final reservationsSheet = excel['Reservations'];
  reservationsSheet.appendRow([
    'Name',
    'Date',
    'Time',
    'DateFormatted',
    'DayOfWeek',
    'Month',
    'Year',
    'Status',
    'Guests',
    'Phone',
    'Table',
    'Participants',
    'Area',
    'Occasion',
    'SpecialRequest',
  ]);

  final dateFormatter = DateFormat('yyyy-MM-dd');
  final dayFormatter = DateFormat('EEEE');
  final timeFormatter = DateFormat('HH:mm');

  for (final b in bookingsList) {
    final date = b.date;
    final dateFormatted = dateFormatter.format(date);
    final dayOfWeek = dayFormatter.format(date);
    final month = date.month;
    final year = date.year;
    final time = b.time.isNotEmpty ? b.time : timeFormatter.format(date);
    final participants = b.participants.join(', ');

    reservationsSheet.appendRow([
      b.name,
      date.toIso8601String(),
      time,
      dateFormatted,
      dayOfWeek,
      month,
      year,
      b.status,
      b.numberOfGuests,
      b.phone,
      b.tableNumber,
      participants,
      b.area,
      b.occasion,
      b.specialRequest,
    ]);
  }

  return excel;
}

/// Creates an Excel file containing reservation statistics and saves it
/// to the application's documents directory. Returns the saved file path.
Future<String> exportReservationStatsToExcel({String? fileName}) async {
  final excel = _buildReservationWorkbook();

  final encoded = excel.encode();
  if (encoded == null) throw Exception('Failed to encode Excel file');
  final bytes = Uint8List.fromList(encoded);

  final dir = await getApplicationDocumentsDirectory();
  final name = fileName ?? 'reservation_stats.xlsx';
  final file = File('${dir.path}/$name');

  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}

/// Returns the generated Excel file bytes without saving to disk.
Future<Uint8List> getReservationStatsExcelBytes() async {
  final excel = _buildReservationWorkbook();
  final encoded = excel.encode();
  if (encoded == null) throw Exception('Failed to encode Excel bytes');
  return Uint8List.fromList(encoded);
}
