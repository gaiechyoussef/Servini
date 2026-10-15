import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/balance/balance_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';

class ChargeModal extends StatefulWidget {
  final Function(double amount, String reason) onConfirm;

  const ChargeModal({
    super.key,
    required this.onConfirm,
  });

  @override
  State<ChargeModal> createState() => _ChargeModalState();
}

class _ChargeModalState extends State<ChargeModal> {
  final TextEditingController _amountController = TextEditingController();
  String _selectedReason = 'Initial Cash Fund';

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BalanceBloc, BalanceState>(
      builder: (context, state) {
        final isProcessing = state is BalanceProcessing;
        
        return CustomBottomSheet(
          width: 400.w,
          height: 350.h,
          title: 'Charge',
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAmountInput(),
              SizedBox(height: 20.h),

              _buildReasonSelection(),
              SizedBox(height: 30.h),

              _buildActionButtons(isProcessing),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAmountInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amount',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _amountController,
          keyboardType: TextInputType.number,
          enabled: !(context.read<BalanceBloc>().state is BalanceProcessing),
          style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.grey4D4D4D,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.greyE3E3E3),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.greyE3E3E3),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.blue0066FF),
            ),
            hintText: '200',
            hintStyle: TextStyle(color: AppColors.whiteColor.withOpacity(0.5)),
          ),
        ),
      ],
    );
  }

  Widget _buildReasonSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Raison',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: Text(
                  'Initial Cash Fund',
                  style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
                ),
                value: 'Initial Cash Fund',
                groupValue: _selectedReason,
                onChanged: (context.read<BalanceBloc>().state is BalanceProcessing) 
                    ? null 
                    : (value) {
                        setState(() {
                          _selectedReason = value!;
                        });
                      },
                activeColor: AppColors.orangeFF6B3F,
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                title: Text(
                  'Cash Recharge',
                  style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
                ),
                value: 'Cash Recharge',
                groupValue: _selectedReason,
                onChanged: (context.read<BalanceBloc>().state is BalanceProcessing) 
                    ? null 
                    : (value) {
                        setState(() {
                          _selectedReason = value!;
                        });
                      },
                activeColor: AppColors.orangeFF9A00,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isProcessing) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: isProcessing ? null : () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.redB42B30,
              foregroundColor: AppColors.whiteColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text('Cancel'),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: isProcessing || !_canConfirm() ? null : _handleConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green4CAF50,
              foregroundColor: AppColors.whiteColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: isProcessing
                ? const CircularProgressIndicator(
                    color: AppColors.whiteColor,
                    strokeWidth: 2,
                  )
                : Text('Confirm'),
          ),
        ),
      ],
    );
  }

  bool _canConfirm() {
    return _amountController.text.isNotEmpty && 
         double.tryParse(_amountController.text) != null;
  }

  void _handleConfirm() {
    final amount = double.parse(_amountController.text);
    widget.onConfirm(amount, _selectedReason);
  }
}