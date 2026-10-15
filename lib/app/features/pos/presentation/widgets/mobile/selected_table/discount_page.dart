import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class DiscountPage extends StatefulWidget {
  const DiscountPage({super.key});

  @override
  State<DiscountPage> createState() => _DiscountPageState();
}

enum _DiscountType { amount, percentage, item }

class _DiscountPageState extends State<DiscountPage> {
  final TextEditingController _amountController =
      TextEditingController(text: '5.00');
  final TextEditingController _itemAdjustmentController =
      TextEditingController(text: '20 %');

  final List<double> _percentageOptions = const [10, 20, 30];

  _DiscountType _selectedType = _DiscountType.amount;
  double _selectedPercentage = 10;
  String? _selectedItemId;

  @override
  void dispose() {
    _amountController.dispose();
    _itemAdjustmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableBloc, TableState>(
      builder: (context, tableState) {
        if (tableState is! TableActive || tableState.selectedTable == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final table = tableState.tables[tableState.selectedTable!];
        if (table == null) {
          return const Center(child: Text('Table not found'));
        }

        final availableItems = _collectDiscountItems(table.orders);

        return Container(
          color: AppColors.black0E0E0E,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDiscountTypeSection(context),
                SizedBox(height: 24.h),
                if (_selectedType == _DiscountType.amount)
                  _buildAmountSection(context),
                if (_selectedType == _DiscountType.percentage)
                  _buildPercentageSection(context),
                if (_selectedType == _DiscountType.item)
                  _buildItemSection(context, availableItems),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _applyDiscount(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green4CAF50,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      'Apply discount',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDiscountTypeSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Discount type',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w700,
              ),
        ),
        SizedBox(height: 16.h),
        _buildTypeOption(
          context,
          label: 'Discount amount',
          type: _DiscountType.amount,
        ),
        SizedBox(height: 12.h),
        _buildTypeOption(
          context,
          label: 'Discount %',
          type: _DiscountType.percentage,
        ),
        SizedBox(height: 12.h),
        _buildTypeOption(
          context,
          label: 'Discount on item',
          type: _DiscountType.item,
        ),
      ],
    );
  }

  Widget _buildAmountSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Amount',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 10.h),
        _buildInputField(
          controller: _amountController,
          hintText: '5.00',
          suffixText: 'DT',
        ),
      ],
    );
  }

  Widget _buildPercentageSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select discount',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: _percentageOptions
              .map(
                (value) => _buildPercentageChip(
                  context,
                  value: value,
                  isSelected: _selectedPercentage == value,
                  onTap: () {
                    setState(() {
                      _selectedPercentage = value;
                    });
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildItemSection(
    BuildContext context,
    List<_DiscountItemData> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select item',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 12.h),
        if (items.isEmpty)
          Text(
            'No items available for discount.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteColor.withOpacity(0.6),
                ),
          )
        else
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: items
                .map(
                  (item) => _buildItemCard(
                    context,
                    data: item,
                    isSelected: _selectedItemId == item.id,
                    onTap: () {
                      setState(() {
                        _selectedItemId =
                            _selectedItemId == item.id ? null : item.id;
                      });
                    },
                  ),
                )
                .toList(),
          ),
        SizedBox(height: 20.h),
        Text(
          'Amount / Percentage',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 8.h),
        _buildInputField(
          controller: _itemAdjustmentController,
          hintText: '20 %',
        ),
      ],
    );
  }

  Widget _buildTypeOption(
    BuildContext context, {
    required String label,
    required _DiscountType type,
  }) {
    final isSelected = _selectedType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.black1B1B1B,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.secondaryColor
                : AppColors.grey848584.withOpacity(0.35),
            width: 1.4,
          ),
        ),
        child: Row(
          children: [
            _buildRadioIndicator(isSelected),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioIndicator(bool isSelected) {
    return Container(
      height: 20.h,
      width: 20.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.secondaryColor : AppColors.grey848584,
          width: 2,
        ),
      ),
      child: isSelected
          ? Container(
              margin: EdgeInsets.all(3.w),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondaryColor,
              ),
            )
          : null,
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    String? hintText,
    String? suffixText,
  }) {
    return TextField(
      controller: controller,
      style: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 15.sp,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.whiteColor.withOpacity(0.5),
          fontSize: 14.sp,
        ),
        suffixText: suffixText,
        suffixStyle: TextStyle(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.w600,
        ),
        filled: true,
        fillColor: AppColors.black131216,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: AppColors.grey848584.withOpacity(0.4),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(
            color: AppColors.grey848584.withOpacity(0.4),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(
            color: AppColors.blue0066FF,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildPercentageChip(
    BuildContext context, {
    required double value,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90.w,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected
                ? AppColors.blue0066FF
                : AppColors.grey848584.withOpacity(0.35),
            width: 1.4,
          ),
          color: isSelected
              ? AppColors.blue0066FF.withOpacity(0.12)
              : Colors.transparent,
        ),
        child: Center(
          child: Text(
            '${value.toStringAsFixed(0)} %',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildItemCard(
    BuildContext context, {
    required _DiscountItemData data,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.blue0066FF
                : AppColors.grey848584.withOpacity(0.35),
            width: 1.4,
          ),
          color: AppColors.black1B1B1B,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
              child: SizedBox(
                height: 80.h,
                width: double.infinity,
                child: data.imageUrl != null
                    ? Image.network(
                        data.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.asset(
                          AppImages.bgPlaceHolderImage,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(
                        AppImages.bgPlaceHolderImage,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${data.price.toStringAsFixed(1)} DT',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.whiteColor.withOpacity(0.7),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _applyDiscount(BuildContext context) {
    String message;
    switch (_selectedType) {
      case _DiscountType.amount:
        message = 'Discount amount: ${_amountController.text} DT';
        break;
      case _DiscountType.percentage:
        message = 'Discount percent: $_selectedPercentage%';
        break;
      case _DiscountType.item:
        message = _selectedItemId == null
            ? 'Select an item to discount.'
            : 'Discount on item $_selectedItemId applied.';
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  List<_DiscountItemData> _collectDiscountItems(List<domain.Order> orders) {
    final seen = <String, _DiscountItemData>{};
    for (final order in orders) {
      for (final item in order.items) {
        seen.putIfAbsent(
          item.id,
          () => _DiscountItemData(
            id: item.id,
            name: item.name,
            price: item.price,
            imageUrl: item.imageUrl,
          ),
        );
      }
    }
    return seen.values.toList();
  }
}

class _DiscountItemData {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;

  const _DiscountItemData({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
  });
}
