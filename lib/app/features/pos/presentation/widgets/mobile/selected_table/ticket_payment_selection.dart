import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/presentation/widgets/modals/debiteur_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/offre_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_network_printer_sheet.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class TicketPaymentSelection extends StatefulWidget {
  final String tableNumber;
  final List<domain.Order> orders;
  final double subtotal;
  final double taxTotal;
  final double discountTotal;
  final double totalDue;
  final int totalItems;
  final String receiptId;
  final DateTime timestamp;
  final VoidCallback onBack;

  const TicketPaymentSelection({
    super.key,
    required this.tableNumber,
    required this.orders,
    required this.subtotal,
    required this.taxTotal,
    required this.discountTotal,
    required this.totalDue,
    required this.totalItems,
    required this.receiptId,
    required this.timestamp,
    required this.onBack,
  });

  @override
  State<TicketPaymentSelection> createState() => _TicketPaymentSelectionState();
}

class _TicketPaymentSelectionState extends State<TicketPaymentSelection> {
  String _selectedPaymentType = 'Cash';
  String? _selectedOffre;
  String? _selectedDebiteur;

  void _onPaymentTypeChanged(String type) {
    setState(() {
      _selectedPaymentType = type;
      if (type != 'Offre') {
        _selectedOffre = null;
      }
      if (type != 'Débiteur') {
        _selectedDebiteur = null;
      }
    });
  }

  Future<void> _onSelectOffre() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => OffreModal(
        onOffreSelected: (offre) {
          setState(() {
            _selectedPaymentType = 'Offre';
            _selectedOffre = offre;
          });
        },
      ),
    );
  }

  Future<void> _onSelectDebiteur() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DebiteurModal(
        onDebiteurSelected: (debiteur) {
          setState(() {
            _selectedPaymentType = 'Débiteur';
            _selectedDebiteur = debiteur;
          });
        },
      ),
    );
  }

  Future<void> _onPay() async {
    if (_selectedPaymentType == 'Offre' && _selectedOffre == null) {
      await _onSelectOffre();
      if (_selectedOffre == null) return;
    }
    if (_selectedPaymentType == 'Débiteur' && _selectedDebiteur == null) {
      await _onSelectDebiteur();
      if (_selectedDebiteur == null) return;
    }

    final paymentLabel =
        _selectedPaymentType == 'Offre' && _selectedOffre != null
            ? 'Offre ($_selectedOffre)'
            : _selectedPaymentType == 'Débiteur' && _selectedDebiteur != null
                ? 'Débiteur ($_selectedDebiteur)'
                : _selectedPaymentType;

    await TicketNetworkPrinterSheet.show(
      context: context,
      tableNumber: widget.tableNumber,
      orders: widget.orders,
      subtotal: widget.subtotal,
      taxTotal: widget.taxTotal,
      discountTotal: widget.discountTotal,
      totalDue: widget.totalDue,
      totalItems: widget.totalItems,
      receiptId: widget.receiptId,
      timestamp: widget.timestamp,
      paymentMethod: paymentLabel,
    );

    if (!mounted) return;
    widget.onBack();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Type',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(height: 20.h),
          _PaymentOptionWidget(
            title: 'Cash',
            iconPath: AppImages.cashIcon,
            isSelected: _selectedPaymentType == 'Cash',
            onTap: () => _onPaymentTypeChanged('Cash'),
          ),
          SizedBox(height: 12.h),
          _PaymentOptionWidget(
            title: 'TPE',
            iconPath: AppImages.tpeIcon,
            isSelected: _selectedPaymentType == 'TPE',
            onTap: () => _onPaymentTypeChanged('TPE'),
          ),
          SizedBox(height: 12.h),
          _PaymentOptionWidget(
            title: 'Offre',
            iconPath: null,
            isSelected: _selectedPaymentType == 'Offre',
            onTap: _onSelectOffre,
          ),
          SizedBox(height: 12.h),
          _PaymentOptionWidget(
            title: 'Débiteur',
            iconPath: null,
            isSelected: _selectedPaymentType == 'Débiteur',
            onTap: _onSelectDebiteur,
          ),
          SizedBox(height: 12.h),
          if (_selectedPaymentType == 'Offre' && _selectedOffre != null)
            Padding(
              padding: EdgeInsets.only(top: 12.h),
              child: Text(
                'Selected offer: $_selectedOffre',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor.withOpacity(0.7),
                    ),
              ),
            ),
          if (_selectedPaymentType == 'Débiteur' && _selectedDebiteur != null)
            Padding(
              padding: EdgeInsets.only(top: 12.h),
              child: Text(
                'Selected debtor: $_selectedDebiteur',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor.withOpacity(0.7),
                    ),
              ),
            ),
          SizedBox(height: 32.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _onPay,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.green4CAF50,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'Pay ${widget.totalDue.toStringAsFixed(2)} DT',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentOptionWidget extends StatelessWidget {
  final String title;
  final String? iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOptionWidget({
    required this.title,
    this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.blue0066FF : AppColors.grey848584,
            width: 2,
          ),
          color: isSelected
              ? AppColors.blue0066FF.withOpacity(0.1)
              : AppColors.grey848584.withOpacity(0.1),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 17.3.h,
                    width: 17.3.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.blue0066FF
                            : AppColors.grey848584,
                      ),
                      color: isSelected ? AppColors.blue0066FF : null,
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            size: 12.sp,
                            color: AppColors.whiteColor,
                          )
                        : null,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (iconPath != null) ...[
                  ThemedSvg(
                    iconPath!,
                    width: 24.w,
                    height: 24.h,
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.whiteColor,
                  ),
                  SizedBox(width: 10.w),
                ],
                Text(
                  title,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.blue0066FF
                        : AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
