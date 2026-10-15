import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/refund_method_option.dart';

class RefundContent extends StatelessWidget {
  final List<OrderItem> refundItems;
  final String refundReason;
  final Function(String) onPaymentTypeChanged;
  final VoidCallback onCompleteRefund;

  const RefundContent({
    super.key,
    required this.refundItems,
    required this.refundReason,
    required this.onPaymentTypeChanged,
    required this.onCompleteRefund,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        print('DEBUG: RefundContent state: $state');
        
        String? selectedPaymentType;
        final isLoading = state is PaymentProcessing;
        
        if (state is PaymentSessionActive) {
          selectedPaymentType = _getPaymentTypeString(state.session.paymentType);
          print('DEBUG: RefundContent - Selected payment type: $selectedPaymentType');
        } else if (state is PaymentProcessing) {
          selectedPaymentType = _getPaymentTypeString(state.session.paymentType);
          print('DEBUG: RefundContent - Processing with payment type: $selectedPaymentType');
        } else if (state is PaymentInitial) {
          selectedPaymentType = null;
          print('DEBUG: RefundContent - Initial state, no payment type selected');
        }

        return Expanded(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Text(
                      "Refund Method",
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: RefundMethodOption(
                              label: "Cash",
                              iconPath: AppImages.cashIcon,
                              isSelected: selectedPaymentType == "Cash",
                              onTap: () {
                                print('DEBUG: RefundContent - Cash selected');
                                onPaymentTypeChanged("Cash");
                              },
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: RefundMethodOption(
                              label: "Bon d'achat",
                              iconPath: null,
                              isSelected: selectedPaymentType == "Bon d'achat",
                              onTap: () {
                                print('DEBUG: RefundContent - Bon d\'achat selected');
                                onPaymentTypeChanged("Bon d'achat");
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      Row(
                        children: [
                          SizedBox(
                            width: 414.w,
                            child: RefundMethodOption(
                              label: "Points fidélité",
                              iconPath: null,
                              isSelected: selectedPaymentType == "Points fidélité",
                              onTap: () {
                                print('DEBUG: RefundContent - Points fidélité selected');
                                onPaymentTypeChanged("Points fidélité");
                              },
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.black212121,
                  border: Border(
                    top: BorderSide(
                      color: AppColors.grey848584.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                ),
                child: ElevatedButton(
                  onPressed: selectedPaymentType != null && !isLoading ? onCompleteRefund : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedPaymentType != null && !isLoading
                        ? AppColors.redB42B30
                        : AppColors.grey848584,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 32.w),
                    minimumSize: Size(double.infinity, 56.h),
                  ),
                  child: isLoading
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.whiteColor),
                          ),
                        )
                      : Text(
                          "Process Refund",
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getPaymentTypeString(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return 'Cash';
      case PaymentType.tpe:
        return 'TPE';
      case PaymentType.offre:
        return 'Offre';
      case PaymentType.debiteur:
        return 'Débiteur';
      case PaymentType.bonAchat:
        return "Bon d'achat";
      case PaymentType.pointsFidelite:
        return "Points fidélité";
    }
  }
}