import 'dart:io';

import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';

class EscPosTicketPayload {
  final String receiptId;
  final DateTime timestamp;
  final String operatorName;
  final String cashierName;
  final String cashRegister;
  final String tableNumber;
  final String orderType;
  final String paymentMethod;
  final List<domain.Order> orders;
  final double subtotal;
  final double taxTotal;
  final double discountTotal;
  final double totalDue;
  final int totalItems;

  const EscPosTicketPayload({
    required this.receiptId,
    required this.timestamp,
    required this.operatorName,
    required this.cashierName,
    required this.cashRegister,
    required this.tableNumber,
    required this.orderType,
    required this.paymentMethod,
    required this.orders,
    required this.subtotal,
    required this.taxTotal,
    required this.discountTotal,
    required this.totalDue,
    required this.totalItems,
  });
}

class EscPosRefundTicketPayload {
  final String receiptId;
  final DateTime timestamp;
  final String operatorName;
  final String cashierName;
  final String cashRegister;
  final String tableNumber;
  final String refundMethod;
  final String? originalTicketReference;
  final List<domain.Order> refundOrders;
  final double subtotal;
  final double taxTotal;
  final double discountTotal;
  final double totalRefunded;
  final int totalItems;

  const EscPosRefundTicketPayload({
    required this.receiptId,
    required this.timestamp,
    required this.operatorName,
    required this.cashierName,
    required this.cashRegister,
    required this.tableNumber,
    required this.refundMethod,
    this.originalTicketReference,
    required this.refundOrders,
    required this.subtotal,
    required this.taxTotal,
    required this.discountTotal,
    required this.totalRefunded,
    required this.totalItems,
  });
}

class EscPosPrintResult {
  final bool isSuccess;
  final String message;

  const EscPosPrintResult._(this.isSuccess, this.message);

  factory EscPosPrintResult.success(String message) =>
      EscPosPrintResult._(true, message);

  factory EscPosPrintResult.failure(String message) =>
      EscPosPrintResult._(false, message);
}

class EscPosTicketPrinter {
  EscPosTicketPrinter._();

  static final EscPosTicketPrinter instance = EscPosTicketPrinter._();

  String? _lastIp;
  int? _lastPort;

  String get lastIp => _lastIp ?? '192.168.1.212';
  int get lastPort => _lastPort ?? 9100;

  Future<EscPosPrintResult> printTicket({
    required String host,
    required int port,
    required EscPosTicketPayload payload,
  }) async {
    if (payload.totalItems == 0) {
      return EscPosPrintResult.failure('Ticket is empty.');
    }

    try {
      final profile = await CapabilityProfile.load();
      final generator = Generator(PaperSize.mm80, profile);
      final bytes = _buildTicketBytes(generator, payload);

      final socket = await Socket.connect(
        host,
        port,
        timeout: const Duration(seconds: 5),
      );
      socket.add(bytes);
      await socket.flush();
      await socket.close();

      _lastIp = host;
      _lastPort = port;

      return EscPosPrintResult.success('Ticket sent to $host:$port');
    } on SocketException {
      return EscPosPrintResult.failure(
        'Unable to reach the printer. Check IP/port and try again.',
      );
    } catch (error) {
      return EscPosPrintResult.failure('Printing failed: $error');
    }
  }

  Future<EscPosPrintResult> printRefundTicket({
    required String host,
    required int port,
    required EscPosRefundTicketPayload payload,
  }) async {
    if (payload.totalItems == 0) {
      return EscPosPrintResult.failure('Refund ticket is empty.');
    }

    try {
      final profile = await CapabilityProfile.load();
      final generator = Generator(PaperSize.mm80, profile);
      final bytes = _buildRefundTicketBytes(generator, payload);

      final socket = await Socket.connect(
        host,
        port,
        timeout: const Duration(seconds: 5),
      );
      socket.add(bytes);
      await socket.flush();
      await socket.close();

      _lastIp = host;
      _lastPort = port;

      return EscPosPrintResult.success('Refund ticket sent to $host:$port');
    } on SocketException {
      return EscPosPrintResult.failure(
        'Unable to reach the printer. Check IP/port and try again.',
      );
    } catch (error) {
      return EscPosPrintResult.failure('Printing failed: $error');
    }
  }

  List<int> _buildTicketBytes(
    Generator generator,
    EscPosTicketPayload payload,
  ) {
    final bytes = <int>[];
    final separator = '----------------------------------------';

    bytes.addAll(generator.text(
      'Bowlin Roll',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        height: PosTextSize.size2,
        width: PosTextSize.size2,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.text(
      'Route touristique Sousse',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      'Tel : 51 51 91 61',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      'Matricule fiscal : 123456/A/M/000',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.feed(1));

    bytes.addAll(generator.text(
      'TICKET CLIENT',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        height: PosTextSize.size2,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.feed(1));

    bytes.addAll(generator.row([
      PosColumn(
        width: 6,
        text: 'Ticket N° : ${payload.receiptId}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: payload.orderType,
        styles: const PosStyles(align: PosAlign.right, codeTable: 'CP1252'),
      ),
    ]));
    bytes.addAll(generator.row([
      PosColumn(
        width: 6,
        text:
            'Date : ${_formatDate(payload.timestamp)} ${_formatTime(payload.timestamp)}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: 'Caissier : ${payload.cashierName}',
        styles: const PosStyles(align: PosAlign.right, codeTable: 'CP1252'),
      ),
    ]));
    bytes.addAll(generator.row([
      PosColumn(
        width: 6,
        text: 'Caisse : ${payload.cashRegister}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: 'Table : ${payload.tableNumber}',
        styles: const PosStyles(align: PosAlign.right, codeTable: 'CP1252'),
      ),
    ]));
    bytes.addAll(generator.text(
      'Paiement : ${payload.paymentMethod}',
      styles: const PosStyles(codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      'Opérateur : ${payload.operatorName}',
      styles: const PosStyles(codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      separator,
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    for (final order in payload.orders) {
      for (final item in order.items) {
        bytes.addAll(_buildItemRow(generator, item));
        if (item.extras.isNotEmpty) {
          for (final extra in item.extras) {
            bytes.addAll(generator.text(
              '+ $extra',
              styles: const PosStyles(codeTable: 'CP1252'),
            ));
          }
        }
      }
      if ((order.notes ?? '').trim().isNotEmpty) {
        bytes.addAll(generator.text(
          order.notes!.trim(),
          styles: const PosStyles(align: PosAlign.left, codeTable: 'CP1252'),
        ));
      }
      bytes.addAll(generator.feed(1));
    }

    bytes.addAll(generator.text(
      separator,
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    final extrasTotal = (payload.totalDue -
            payload.subtotal +
            payload.discountTotal -
            payload.taxTotal)
        .clamp(0, double.infinity)
        .toDouble();

    bytes.addAll(_totalsRow(
      generator,
      'Sous-total produit',
      payload.subtotal,
    ));
    bytes.addAll(_totalsRow(
      generator,
      'Extras',
      extrasTotal,
    ));
    bytes.addAll(_totalsRow(
      generator,
      'Remise',
      -payload.discountTotal.abs(),
    ));
    bytes.addAll(_totalsRow(
      generator,
      'TVA',
      payload.taxTotal,
    ));

    bytes.addAll(generator.text(separator));
    bytes.addAll(_totalsRow(
      generator,
      'TOTAL TTC',
      payload.totalDue,
      bold: true,
    ));
    bytes.addAll(_totalsRow(
      generator,
      'Montant reçu',
      payload.totalDue,
    ));
    bytes.addAll(_totalsRow(
      generator,
      'Monnaie rendue',
      0,
    ));
    bytes.addAll(generator.text(separator));
    bytes.addAll(generator.text(
      'Merci pour votre visite !',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.feed(2));
    bytes.addAll(generator.cut());
    return bytes;
  }

  List<int> _buildItemRow(Generator generator, POSItem item) {
    final total = item.price * item.quantity;
    return generator.row([
      PosColumn(
        width: 9,
        text: '${item.quantity}x ${item.name}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 3,
        text: _formatCurrency(total),
        styles: const PosStyles(
          align: PosAlign.right,
          codeTable: 'CP1252',
        ),
      ),
    ]);
  }

  List<int> _totalsRow(
    Generator generator,
    String label,
    double amount, {
    bool bold = false,
  }) {
    return generator.row([
      PosColumn(
        width: 8,
        text: label,
        styles: PosStyles(bold: bold, codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 4,
        text: '${_formatCurrency(amount)} DT',
        styles: PosStyles(
          align: PosAlign.right,
          bold: bold,
          codeTable: 'CP1252',
        ),
      ),
    ]);
  }

  static String _formatCurrency(double value) =>
      value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);

  static String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';

  static String _formatTime(DateTime date) =>
      '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

  List<int> _buildRefundTicketBytes(
    Generator generator,
    EscPosRefundTicketPayload payload,
  ) {
    final bytes = <int>[];
    final separator = '----------------------------------------';

    // Header
    bytes.addAll(generator.text(
      'Bowlin Roll',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        height: PosTextSize.size2,
        width: PosTextSize.size2,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.text(
      'Route touristique Sousse',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      'Tel : 51 51 91 61',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.text(
      'Matricule fiscal : 123456/A/M/000',
      styles: const PosStyles(align: PosAlign.center, codeTable: 'CP1252'),
    ));
    bytes.addAll(generator.feed(1));

    // Refund Ticket Title
    bytes.addAll(generator.text(
      'TICKET DE RETOUR',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        height: PosTextSize.size2,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.feed(1));

    // Ticket Number
    bytes.addAll(generator.text(
      'Ticket N° : ${payload.receiptId}',
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    // Date and Cashier
    bytes.addAll(generator.row([
      PosColumn(
        width: 6,
        text:
            'Date : ${_formatDate(payload.timestamp)} ${_formatTime(payload.timestamp)}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: 'Caissier : ${payload.cashierName}',
        styles: const PosStyles(align: PosAlign.right, codeTable: 'CP1252'),
      ),
    ]));

    // Caisse and Table
    bytes.addAll(generator.row([
      PosColumn(
        width: 6,
        text: 'Caisse : ${payload.cashRegister}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: 'Table : ${payload.tableNumber}',
        styles: const PosStyles(align: PosAlign.right, codeTable: 'CP1252'),
      ),
    ]));

    // Refund Method
    bytes.addAll(generator.text(
      'Remboursement : ${payload.refundMethod}',
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    // Original Ticket Reference (if available)
    if (payload.originalTicketReference != null) {
      bytes.addAll(generator.text(
        'Référence initial : ${payload.originalTicketReference}',
        styles: const PosStyles(codeTable: 'CP1252'),
      ));
    }

    bytes.addAll(generator.text(
      separator,
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    // Returned Articles Section
    bytes.addAll(generator.text(
      'ARTICLES RETOURNÉS',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.feed(1));

    for (final order in payload.refundOrders) {
      for (final item in order.items) {
        bytes.addAll(_buildRefundItemRow(generator, item));
        if (item.extras.isNotEmpty) {
          for (final extra in item.extras) {
            bytes.addAll(generator.text(
              '+ $extra',
              styles: const PosStyles(codeTable: 'CP1252'),
            ));
          }
        }
      }
    }

    bytes.addAll(generator.text(
      separator,
      styles: const PosStyles(codeTable: 'CP1252'),
    ));

    // Summary
    bytes.addAll(_totalsRow(
      generator,
      'Sous-total produit',
      payload.subtotal,
    ));
    if (payload.discountTotal > 0) {
      bytes.addAll(_totalsRow(
        generator,
        'Remise (5%)',
        -payload.discountTotal.abs(),
      ));
    }
    bytes.addAll(_totalsRow(
      generator,
      'TVA (7%)',
      payload.taxTotal,
    ));

    bytes.addAll(generator.text(separator));
    
    // Total Refunded
    bytes.addAll(_totalsRow(
      generator,
      'TOTAL REMBOURSÉ',
      payload.totalRefunded,
      bold: true,
    ));

    bytes.addAll(generator.text(separator));
    bytes.addAll(generator.text(
      'Merci pour votre visite !',
      styles: const PosStyles(
        align: PosAlign.center,
        bold: true,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.text(
      'Remboursement effectué selon nos conditions de retour.',
      styles: const PosStyles(
        align: PosAlign.center,
        codeTable: 'CP1252',
      ),
    ));
    bytes.addAll(generator.feed(2));
    bytes.addAll(generator.cut());
    return bytes;
  }

  List<int> _buildRefundItemRow(Generator generator, POSItem item) {
    final total = item.price * item.quantity;
    // Extract last 4 characters of item ID for display
    final itemIdSuffix = item.id.length >= 4 
        ? item.id.substring(item.id.length - 4) 
        : item.id.padLeft(4, '0');
    
    return generator.row([
      PosColumn(
        width: 3,
        text: '#$itemIdSuffix',
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 6,
        text: item.name,
        styles: const PosStyles(codeTable: 'CP1252'),
      ),
      PosColumn(
        width: 3,
        text: _formatCurrency(total),
        styles: const PosStyles(
          align: PosAlign.right,
          codeTable: 'CP1252',
        ),
      ),
    ]);
  }
}
