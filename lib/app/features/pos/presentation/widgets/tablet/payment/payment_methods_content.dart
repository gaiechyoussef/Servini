import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class PaymentMethodsContent extends StatelessWidget {
  final String? selectedPaymentType;
  final String? selectedPaymentMethod;
  final String? selectedSplitOption;
  final SplitMode splitMode;
  final Map<String, bool> selectedPersons;
  final double tipAmount;
  final double totalAmount;
  final Function(String) onPaymentTypeChanged;
  final Function(String) onPaymentMethodChanged;
  final Function(String) onSplitOptionChanged;
  final Function(SplitMode) onSplitModeChanged;
  final Function(Map<String, bool>) onPersonSelectionChanged;
  final VoidCallback onDiscountTypes;
  final VoidCallback onOffreModal;
  final VoidCallback onDebiteurModal;
  final VoidCallback onTipsModal;
  final VoidCallback onPaymentComplete;

  const PaymentMethodsContent({
    super.key,
    this.selectedPaymentType,
    this.selectedPaymentMethod,
    this.selectedSplitOption,
    required this.splitMode,
    required this.selectedPersons,
    required this.tipAmount,
    required this.totalAmount,
    required this.onPaymentTypeChanged,
    required this.onPaymentMethodChanged,
    required this.onSplitOptionChanged,
    required this.onSplitModeChanged,
    required this.onPersonSelectionChanged,
    required this.onDiscountTypes,
    required this.onOffreModal,
    required this.onDebiteurModal,
    required this.onTipsModal,
    required this.onPaymentComplete,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        final isLoading = state is PaymentProcessing;

        return Expanded(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Payment Type",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPaymentOption(
                            "Cash",
                            AppImages.cashIcon,
                            selectedPaymentType == "Cash",
                            onTap: () => onPaymentTypeChanged("Cash"),
                          ),
                          SizedBox(width: 8.w),
                          _buildPaymentOption(
                            "TPE",
                            AppImages.tpeIcon,
                            selectedPaymentType == "TPE",
                            onTap: () => onPaymentTypeChanged("TPE"),
                          ),
                        ],
                      ),
                      SizedBox(height: 14.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPaymentOption(
                            "Offre",
                            null,
                            selectedPaymentType == "Offre",
                            onTap: onOffreModal,
                          ),
                          SizedBox(width: 8.w),
                          _buildPaymentOption(
                            "Débiteur",
                            null,
                            selectedPaymentType == "Débiteur",
                            onTap: onDebiteurModal,
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Payment Method",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPaymentOption(
                            "All",
                            AppImages.perPersonIcon,
                            selectedPaymentMethod == "All",
                            onTap: () => onPaymentMethodChanged("All"),
                          ),
                          SizedBox(width: 8.w),
                          _buildPaymentOption(
                            "Split",
                            AppImages.transferPos,
                            selectedPaymentMethod == "Split",
                            onTap: () => onPaymentMethodChanged("Split"),
                          ),
                        ],
                      ),
                      if (selectedPaymentMethod == "Split") ...[
                        SizedBox(height: 20.h),
                        Text(
                          "Split",
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        SizedBox(height: 20.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildPaymentOption(
                              "Per person",
                              AppImages.perPersonIcon,
                              selectedSplitOption == "Per person",
                              onTap: () {
                                onSplitOptionChanged("Per person");
                                onSplitModeChanged(SplitMode.perPerson);
                              },
                            ),
                            SizedBox(width: 8.w),
                            _buildPaymentOption(
                              "Per article",
                              AppImages.transferPos,
                              selectedSplitOption == "Per article",
                              onTap: () {
                                onSplitOptionChanged("Per article");
                                onSplitModeChanged(SplitMode.perArticle);
                              },
                            ),
                          ],
                        ),
                      ],
                      SizedBox(height: 20.h),
                      Text(
                        "+ Add Tips",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      SizedBox(height: 20.h),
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
                      SizedBox(height: 20.h),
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
                  onPressed: _canProceedWithPayment() && !isLoading
                      ? onPaymentComplete
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _canProceedWithPayment() && !isLoading
                        ? AppColors.green4CAF50
                        : AppColors.grey848584,
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: isLoading
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.whiteColor),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Pay",
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              '${totalAmount.toStringAsFixed(2)} DT',
                              style: TextStyle(
                                color: AppColors.whiteColor,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  bool _canProceedWithPayment() {
    return selectedPaymentType != null &&
        (selectedPaymentMethod == "All" ||
            (selectedPaymentMethod == "Split" && selectedSplitOption != null));
  }

  Widget _buildPaymentOption(
    String title,
    String? iconPath,
    bool isSelected, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130.h,
        width: 400.w,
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
                    iconPath,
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
