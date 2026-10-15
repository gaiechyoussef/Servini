import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/presentation/services/esc_pos_ticket_printer.dart';
import 'package:srp/config/colors/app_colors.dart';

class TicketNetworkPrinterSheet {
  static Future<void> show({
    required BuildContext context,
    required String tableNumber,
    required List<domain.Order> orders,
    required double subtotal,
    required double taxTotal,
    required double discountTotal,
    required double totalDue,
    required int totalItems,
    required String receiptId,
    required DateTime timestamp,
    required String paymentMethod,
  }) async {
    if (orders.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nothing to print for this ticket.')),
      );
      return;
    }

    // Determine order type from receiptId format
    String orderTypeText = 'DINE IN';
    if (receiptId.contains('-TK-')) {
      orderTypeText = 'TAKEAWAY';
    } else if (receiptId.contains('-DI-')) {
      orderTypeText = 'DINE IN';
    }
    
    final payload = EscPosTicketPayload(
      receiptId: receiptId,
      timestamp: timestamp,
      operatorName: 'Mariam A.',
      cashierName: 'Maha A.',
      cashRegister: 'N°2',
      tableNumber: tableNumber,
      orderType: orderTypeText,
      orders: orders,
      subtotal: subtotal,
      taxTotal: taxTotal,
      discountTotal: discountTotal,
      totalDue: totalDue,
      totalItems: totalItems,
      paymentMethod: paymentMethod,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => _NetworkPrinterSheet(
        rootContext: context,
        service: EscPosTicketPrinter.instance,
        payload: payload,
      ),
    );
  }
}

class _NetworkPrinterSheet extends StatefulWidget {
  const _NetworkPrinterSheet({
    required this.rootContext,
    required this.service,
    required this.payload,
  });

  final BuildContext rootContext;
  final EscPosTicketPrinter service;
  final EscPosTicketPayload payload;

  @override
  State<_NetworkPrinterSheet> createState() => _NetworkPrinterSheetState();
}

class _NetworkPrinterSheetState extends State<_NetworkPrinterSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ipController;
  late final TextEditingController _portController;
  bool _isPrinting = false;

  @override
  void initState() {
    super.initState();
    _ipController = TextEditingController(text: widget.service.lastIp);
    _portController =
        TextEditingController(text: widget.service.lastPort.toString());
  }

  @override
  void dispose() {
    _ipController.dispose();
    _portController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16.w,
          24.h,
          16.w,
          bottomPadding + 24.h,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Network printer',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: _isPrinting
                        ? null
                        : () {
                            _ipController.text = widget.service.lastIp;
                            _portController.text =
                                widget.service.lastPort.toString();
                          },
                    tooltip: 'Use last saved',
                    icon: const Icon(Icons.history),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                'Ticket ${widget.payload.receiptId} • Table ${widget.payload.tableNumber}',
                style: textTheme.bodySmall?.copyWith(
                  color: textTheme.bodySmall?.color?.withOpacity(0.7),
                ),
              ),
              Text(
                'Total ${widget.payload.totalDue.toStringAsFixed(2)} DT',
                style: textTheme.bodySmall?.copyWith(
                  color: textTheme.bodySmall?.color?.withOpacity(0.7),
                ),
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: _ipController,
                decoration: const InputDecoration(
                    labelText: 'Printer IP address',
                    fillColor: AppColors.greyD0D0D0),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'IP address is required';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              TextFormField(
                controller: _portController,
                decoration: const InputDecoration(
                    labelText: 'Port', fillColor: AppColors.greyD0D0D0),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final parsed = int.tryParse(value ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid port';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isPrinting ? null : _onPrintPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue0066FF,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    elevation: 0,
                  ),
                  child: _isPrinting
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          'Print now',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onPrintPressed() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final host = _ipController.text.trim();
    final port = int.parse(_portController.text.trim());

    setState(() {
      _isPrinting = true;
    });

    final result = await widget.service.printTicket(
      host: host,
      port: port,
      payload: widget.payload,
    );

    if (!mounted) return;

    setState(() {
      _isPrinting = false;
    });

    final messenger = ScaffoldMessenger.of(widget.rootContext);
    if (result.isSuccess) {
      messenger.showSnackBar(SnackBar(content: Text(result.message)));
      Navigator.of(context).pop();
    } else {
      messenger.showSnackBar(SnackBar(content: Text(result.message)));
    }
  }
}

