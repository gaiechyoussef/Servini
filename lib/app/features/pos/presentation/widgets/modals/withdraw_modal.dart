import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/cash_register.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/balance_view.dart';

class WithdrawModal extends StatefulWidget {
  final List<CashRegister> cashRegisters;
  final Function(String registerId, double amount) onConfirm;

  const WithdrawModal({
    super.key,
    required this.cashRegisters,
    required this.onConfirm,
  });

  @override
  State<WithdrawModal> createState() => _WithdrawModalState();
}

class _WithdrawModalState extends State<WithdrawModal> {
  String? _selectedRegister;
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _reasonController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      width: 400.w,
      height: 450.h,
      title: 'Withdraw cash',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAmountInput(),
          SizedBox(height: 20.h),

          _buildReasonInput(),
          SizedBox(height: 30.h),

          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildRegisterSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sélectionner la caisse',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          value: _selectedRegister,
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
          ),
          dropdownColor: AppColors.grey4D4D4D,
          style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
          items: widget.cashRegisters.map((register) {
            return DropdownMenuItem<String>(
              value: register.id,
              child: Text(register.name),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedRegister = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildAmountInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Withdrawal amount',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _amountController,
          keyboardType: TextInputType.number,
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

  Widget _buildReasonInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Motif',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w500,
              ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _reasonController,
          maxLines: 3,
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
            hintText: 'write text here ...',
            hintStyle: TextStyle(color: AppColors.whiteColor.withOpacity(0.5)),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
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
            onPressed: _canConfirm() ? _handleConfirm : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green4CAF50,
              foregroundColor: AppColors.whiteColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text('Confirm'),
          ),
        ),
      ],
    );
  }

  bool _canConfirm() {
    return _selectedRegister != null &&
        _amountController.text.isNotEmpty &&
        double.tryParse(_amountController.text) != null;
  }

  void _handleConfirm() {
    final amount = double.parse(_amountController.text);
    widget.onConfirm(_selectedRegister!, amount);
  }
}
