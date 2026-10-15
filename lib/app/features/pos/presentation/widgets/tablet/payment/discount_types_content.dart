import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/discount_type_card.dart';

class DiscountTypesContent extends StatelessWidget {
  final Function(DiscountType) onDiscountTypeSelected;
  final VoidCallback onBack;
  final VoidCallback onApplyDiscount;

  const DiscountTypesContent({
    super.key,
    required this.onDiscountTypeSelected,
    required this.onBack,
    required this.onApplyDiscount,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        DiscountType? selectedDiscountType;
        
        if (state is PaymentSessionActive) {
          selectedDiscountType = state.session.discountType;
        } else if (state is PaymentProcessing) {
          selectedDiscountType = state.session.discountType;
        } else if (state is PaymentInitial) {
          selectedDiscountType = null;
        }
        
        return Expanded(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: onBack,
                          icon: Icon(
                            Icons.arrow_back,
                            color: AppColors.whiteColor,
                          ),
                        ),
                        Text(
                          "Back to Payment",
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    Text(
                      "Discount Type",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 3.5,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                    children: [
                      DiscountTypeCard(
                        title: 'Discount amount',
                        isSelected: selectedDiscountType == DiscountType.amount,
                        onTap: () => onDiscountTypeSelected(DiscountType.amount),
                      ),
                      DiscountTypeCard(
                        title: 'Discount %',
                        isSelected: selectedDiscountType == DiscountType.percentage,
                        onTap: () => onDiscountTypeSelected(DiscountType.percentage),
                      ),
                      DiscountTypeCard(
                        title: 'Discount on item',
                        isSelected: selectedDiscountType == DiscountType.onItem,
                        onTap: () => onDiscountTypeSelected(DiscountType.onItem),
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
                  onPressed: selectedDiscountType != null ? onApplyDiscount : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedDiscountType != null
                        ? AppColors.green4CAF50
                        : AppColors.grey848584,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 32.w),
                    minimumSize: Size(double.infinity, 56.h),
                  ),
                  child: Text(
                    'Apply discount',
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
}