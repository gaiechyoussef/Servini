import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/refund/mobile_refund_check_form.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/refund/mobile_refund_method_selection.dart';
import 'package:srp/config/colors/app_colors.dart';

class MobileRefundModal extends StatefulWidget {
  final String tableNumber;
  final List<OrderItem> orderItems;
  final BuildContext rootContext;

  const MobileRefundModal({
    super.key,
    required this.tableNumber,
    required this.orderItems,
    required this.rootContext,
  });

  @override
  State<MobileRefundModal> createState() => _MobileRefundModalState();
}

class _MobileRefundModalState extends State<MobileRefundModal> {
  final PageController _pageController = PageController();
  List<OrderItem> _selectedItems = [];
  String _reason = '';
  String? _selectedRefundMethod;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: AppColors.black0E0E0E,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: SafeArea(
        top: false,
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            MobileRefundCheckForm(
              tableNumber: widget.tableNumber,
              orderItems: widget.orderItems,
              selectedItems: _selectedItems,
              reason: _reason,
              onItemsChanged: (items) {
                setState(() => _selectedItems = items);
              },
              onReasonChanged: (reason) {
                setState(() => _reason = reason);
              },
              onConfirm: () {
                final selectedPaidItems =
                    _selectedItems.where((item) => item.isPaid).toList();
                if (selectedPaidItems.isEmpty) {
                  // Only unpaid items, show success
                  Navigator.pop(context);
                  _showSuccessPopup(context);
                } else {
                  // Has paid items, go to refund method selection
                  _pageController.animateToPage(
                    1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
            MobileRefundMethodSelection(
              selectedItems: _selectedItems,
              selectedRefundMethod: _selectedRefundMethod,
              onRefundMethodChanged: (method) {
                setState(() => _selectedRefundMethod = method);
              },
              onBack: () {
                _pageController.animateToPage(
                  0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              onRefund: () {
                _processRefund(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _processRefund(BuildContext context) {
    if (_selectedRefundMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a refund method'),
          backgroundColor: AppColors.redB42B30,
        ),
      );
      return;
    }

    final posManagerBloc = context.read<POSManagerBloc>();
    final selectedPaidItems =
        _selectedItems.where((item) => item.isPaid).toList();

    // Process refund (for mobile, we don't need to change mode to 'refund')
    // The refund is processed directly without navigating to payment screen
    if (selectedPaidItems.isNotEmpty) {
      // Store refund info in state for potential future use
      posManagerBloc.add(InitializePaymentFlow(
        tableNumber: widget.tableNumber,
        orderItems: Map.fromEntries(selectedPaidItems
            .asMap()
            .entries
            .map((e) => MapEntry('item_${e.key}', e.value))),
        isRefundMode: true,
        refundItems: selectedPaidItems,
        refundReason: _reason,
      ));
      // Don't change mode to 'refund' for mobile - stay in 'select' mode
      // This ensures we remain on the table overview after refund
    }

    // Close modal and show success popup
    Navigator.pop(context);
    
    // Clear quick action and reset mode to ensure we're back to table overview
    WidgetsBinding.instance.addPostFrameCallback((_) {
      posManagerBloc.add(const ClearQuickAction());
      final currentState = posManagerBloc.state;
      if (currentState is POSManagerActive && currentState.mode != 'select') {
        posManagerBloc.add(const ChangeMode('select'));
      }
    });
    
    _showSuccessPopup(widget.rootContext);
  }

  void _showSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.black0E0E0E,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        content: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: AppColors.green4CAF50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: AppColors.whiteColor,
                  size: 48.sp,
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Your return has been processed',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green4CAF50,
                  minimumSize: Size(double.infinity, 50.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: Text(
                  'OK',
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
