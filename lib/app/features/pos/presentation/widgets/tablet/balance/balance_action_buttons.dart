import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_state.dart';

class BalanceActionButtons extends StatelessWidget {
  final VoidCallback onCharge;
  final VoidCallback onBankTransfer;
  final VoidCallback onWithdraw;

  const BalanceActionButtons({
    super.key,
    required this.onCharge,
    required this.onBankTransfer,
    required this.onWithdraw,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BalanceBloc, BalanceState>(
      builder: (context, state) {
        final isProcessing = state is BalanceProcessing;
        
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildActionButton(
              '+ Charge',
              AppColors.green4CAF50,
              onCharge,
              context,
              isProcessing,
            ),
            SizedBox(width: 14.w),
            _buildActionButton(
              'Bank transfer',
              AppColors.orangeFF6B3F,
              onBankTransfer,
              context,
              isProcessing,
            ),
            SizedBox(width: 14.w),
            _buildActionButton(
              'Withdraw cash',
              AppColors.redB42B30,
              onWithdraw,
              context,
              isProcessing,
            ),
          ],
        );
      },
    );
  }

  Widget _buildActionButton(
    String label,
    Color color,
    VoidCallback onTap,
    BuildContext context,
    bool isProcessing,
  ) {
    return GestureDetector(
      onTap: isProcessing ? null : onTap,
      child: Container(
        width: 277.w,
        height: 67.h,
        decoration: BoxDecoration(
          color: isProcessing ? color.withOpacity(0.5) : color,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: isProcessing
              ? const CircularProgressIndicator(
                  color: AppColors.whiteColor,
                  strokeWidth: 2,
                )
              : Text(
                  label,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
        ),
      ),
    );
  }
}