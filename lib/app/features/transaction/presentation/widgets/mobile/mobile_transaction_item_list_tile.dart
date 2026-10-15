import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';

class MobileTransactionItemListTile extends StatelessWidget {
  final TransactionItemEntity item;

  const MobileTransactionItemListTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainAppBloc, MainAppState>(
      builder: (context, appState) {
        final isDarkMode = appState.isDarkMode;
        return Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.black1C1C1C : AppColors.whiteColor,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: isDarkMode
                  ? AppColors.grey595959
                  : AppColors.blackE3E3E3,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholder
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? AppColors.blackColor
                      : AppColors.greyF9FAFB,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.image,
                  color: isDarkMode
                      ? AppColors.grey848584
                      : AppColors.blue64748B,
                  size: 24.w,
                ),
              ),
              SizedBox(width: 12.w),
              // Item details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isDarkMode
                                ? AppColors.whiteColor
                                : AppColors.black1C1C1C,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Text(
                          'QTY: ${item.quantity}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: isDarkMode
                                    ? AppColors.grey848584
                                    : AppColors.blue64748B,
                              ),
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          'Price: ${item.unitPrice.toStringAsFixed(3)} TND',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: isDarkMode
                                    ? AppColors.grey848584
                                    : AppColors.blue64748B,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Text(
                          'VAT: ${item.vatPercentage}%',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: isDarkMode
                                    ? AppColors.grey848584
                                    : AppColors.blue64748B,
                              ),
                        ),
                        const Spacer(),
                        Text(
                          'Total: ${item.totalLine.toStringAsFixed(3)} TND',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: isDarkMode
                                    ? AppColors.whiteColor
                                    : AppColors.black1C1C1C,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

