import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/toast_utils.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';
import 'package:srp/core/widgets/custom_grid_view.dart';

class TransfertModal extends StatefulWidget {
  final String sourceTable;
  final List<String> emptyTables;
  final List<CustomerData> customers;
  final Function(String) onTransferTable;
  final Function(String, List<String>) onTransferCustomers;

  const TransfertModal({
    super.key,
    required this.sourceTable,
    required this.emptyTables,
    required this.customers,
    required this.onTransferTable,
    required this.onTransferCustomers,
  });

  @override
  State<TransfertModal> createState() => _TransfertModalState();
}

class _TransfertModalState extends State<TransfertModal> {
  String _selectedMode = 'table'; 
  String? _selectedDestinationTable;
  Map<String, bool> _selectedCustomers = {};
  bool _selectAll = false;

  @override
  void initState() {
    super.initState();
    for (var customer in widget.customers) {
      _selectedCustomers[customer.id] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      width: 889.w,
      height: 482.h,
      title: 'Transfert',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildModeSelection(),
          SizedBox(height: 16.h),

          Row(
            children: [
              _buildSourceTableField(),
              SizedBox(width: 16.w),
              _buildDestinationTableField(),
            ],
          ),
          SizedBox(height: 20.h),

          if (_selectedMode == 'customer') ...[
            _buildCustomerSelection(),
            SizedBox(height: 20.h),
          ],
          SizedBox(height: 20.h),

          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildModeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: _buildModeButton(
                'Table',
                'table',
                _selectedMode == 'table',
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildModeButton(
                'People',
                'customer',
                _selectedMode == 'customer',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildModeButton(String label, String value, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMode = value;
          _selectedDestinationTable = null;
        });
      },
      child: Container(
        width: 379.w,
        height: 82.h,
        decoration: BoxDecoration(
          color: AppColors.grey4D4D4D,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.redB42B30 : AppColors.greyE3E3E3,
            width: isSelected ? 2.w : 1.w,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSourceTableField() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Table selected',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            height: 52.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.grey4D4D4D,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.greyE3E3E3),
            ),
            child: Text(
              widget.sourceTable,
              style: TextStyle(
                color: AppColors.whiteColor.withOpacity(0.7),
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationTableField() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Table destination n°',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                ),
          ),
          SizedBox(height: 8.h),
          DropdownButtonFormField<String>(
            value: _selectedDestinationTable,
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
              suffixIcon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.whiteColor,
              ),
            ),
            dropdownColor: AppColors.grey4D4D4D,
            style: TextStyle(color: AppColors.whiteColor, fontSize: 14.sp),
            items: widget.emptyTables.map((table) {
              return DropdownMenuItem<String>(
                value: table,
                child: Text(table),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedDestinationTable = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12.h),
        CustomGridView(
          crossAxisCount: 3,
          crossAxisSpacing: 8.w,
          mainAxisSpacing: 8.h,
          childWidth: 200.w,
          childHeight: 60.h,
          children: widget.customers.map((customer) {
            return _buildCustomerItem(customer);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCustomerItem(CustomerData customer) {
    final isSelected = _selectedCustomers[customer.id] ?? false;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCustomers[customer.id] = !isSelected;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.blue0066FF.withOpacity(0.2)
              : AppColors.grey595959,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.blue0066FF : AppColors.grey848584,
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Row(
            children: [
              Checkbox(
                value: isSelected,
                onChanged: (value) {
                  setState(() {
                    _selectedCustomers[customer.id] = value ?? false;
                  });
                },
                activeColor: AppColors.blue0066FF,
              ),
              SizedBox(width: 8.w),
              CircleAvatar(
                radius: 16.r,
                backgroundImage: NetworkImage(customer.avatarUrl),
                backgroundColor: AppColors.grey848584,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      customer.name,
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${customer.total.toStringAsFixed(2)} DT',
                      style: TextStyle(
                        color: AppColors.green4CAF50,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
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
            onPressed: _canTransfer() ? _handleTransfer : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green4CAF50,
              foregroundColor: AppColors.whiteColor,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text('Transfert'),
          ),
        ),
      ],
    );
  }

  bool _canTransfer() {
    if (_selectedDestinationTable == null) return false;

    if (_selectedMode == 'customer') {
      return _selectedCustomers.values.any((selected) => selected);
    }

    return true;
  }

  void _handleTransfer() {
    if (_selectedMode == 'table') {
      if (_selectedDestinationTable != null) {
        widget.onTransferTable(_selectedDestinationTable!);
        ToastUtils.showSuccess(context, 'Table transférée avec succès !');
      }
    } else {
      final selectedCustomerIds = _selectedCustomers.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toList();

      if (_selectedDestinationTable != null && selectedCustomerIds.isNotEmpty) {
        widget.onTransferCustomers(
            _selectedDestinationTable!, selectedCustomerIds);
        ToastUtils.showSuccess(
          context,
          '${selectedCustomerIds.length} clients transférés avec succès !',
        );
      }
    }
  }
}

class CustomerData {
  final String id;
  final String name;
  final String avatarUrl;
  final double total;

  const CustomerData({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.total,
  });
}
