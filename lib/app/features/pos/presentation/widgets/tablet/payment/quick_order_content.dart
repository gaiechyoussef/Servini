import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class QuickOrderContent extends StatelessWidget {
  final Function(String) onPaymentTypeChanged;
  final VoidCallback onOrderTypeModal;
  final VoidCallback onTipsModal;
  final VoidCallback onDiscountTypes;
  final VoidCallback onPaymentComplete;
  final VoidCallback onOffreModal;
  final VoidCallback onDebiteurModal;

  const QuickOrderContent({
    super.key,
    required this.onPaymentTypeChanged,
    required this.onOrderTypeModal,
    required this.onTipsModal,
    required this.onDiscountTypes,
    required this.onPaymentComplete,
    required this.onOffreModal,
    required this.onDebiteurModal,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        String? selectedPaymentType;
        double tipAmount = 0.0;
        
        if (state is PaymentSessionActive) {
          selectedPaymentType = _getPaymentTypeString(state.session.paymentType);
          tipAmount = state.session.tipAmount;
        } else if (state is PaymentProcessing) {
          selectedPaymentType = _getPaymentTypeString(state.session.paymentType);
          tipAmount = state.session.tipAmount;
        } else if (state is PaymentInitial) {
          selectedPaymentType = null;
          tipAmount = 0.0;
        }

        return Expanded(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Text(
                      "Quick Order Payment",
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
                            child: _buildQuickOrderPaymentOption(
                              "Cash",
                              AppImages.cashIcon,
                              selectedPaymentType == "Cash",
                              onTap: () => onPaymentTypeChanged("Cash"),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: _buildQuickOrderPaymentOption(
                              "TPE",
                              AppImages.tpeIcon,
                              selectedPaymentType == "TPE",
                              onTap: () => onPaymentTypeChanged("TPE"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickOrderPaymentOption(
                              "Débiteur",
                              null,
                              selectedPaymentType == "Débiteur",
                              onTap: onDebiteurModal,
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: _buildQuickOrderPaymentOption(
                              "Offre",
                              null,
                              selectedPaymentType == "Offre",
                              onTap: onOffreModal,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),

                      OutlinedButton(
                        onPressed: onTipsModal,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.transparentColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.81.r),
                          ),
                          side: BorderSide(
                            color: AppColors.secondaryColor,
                            width: 1.5.w,
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 10.21.h,
                            horizontal: 20.43.w,
                          ),
                          minimumSize: Size(158.w, 56.h),
                        ),
                        child: Text(
                          tipAmount > 0.0
                              ? '+${tipAmount.toStringAsFixed(2)} dt'
                              : '+Add tips',
                          style: TextStyle(
                            color: AppColors.secondaryColor,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),

                      ElevatedButton(
                        onPressed: onDiscountTypes,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.81.r),
                          ),
                          side: BorderSide(
                            color: AppColors.secondaryColor,
                            width: 1.5.w,
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 10.21.h,
                            horizontal: 20.43.w,
                          ),
                          minimumSize: Size(158.w, 56.h),
                        ),
                        child: Text(
                          '+Add discount',
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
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
                  onPressed: selectedPaymentType != null ? onOrderTypeModal : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedPaymentType != null
                        ? AppColors.green4CAF50
                        : AppColors.grey848584,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 32.w),
                    minimumSize: Size(double.infinity, 56.h),
                  ),
                  child: Text(
                    "Next",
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

  Widget _buildQuickOrderPaymentOption(
    String title,
    String? iconPath,
    bool isSelected, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130.h,
        width: 414.w,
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
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Container(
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
            ),
            if (iconPath != null) ...[
              ThemedSvg(
                iconPath,
                width: 24.w,
                height: 24.h,
                color: isSelected ? AppColors.blue0066FF : AppColors.whiteColor,
              ),
              SizedBox(width: 16.w),
            ],
            Text(
              title,
              style: TextStyle(
                color: isSelected ? AppColors.blue0066FF : AppColors.whiteColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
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