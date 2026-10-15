// lib/app/features/pos/presentation/widgets/modals/transfert_mobile_modal.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/transfert_modal.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';

class TransfertMobileModal extends StatefulWidget {
  final String sourceTable;
  final List<String> emptyTables;
  final List<CustomerData> customers;
  final Function(String) onTransferTable;
  final Function(String, List<String>) onTransferCustomers;

  const TransfertMobileModal({
    super.key,
    required this.sourceTable,
    required this.emptyTables,
    required this.customers,
    required this.onTransferTable,
    required this.onTransferCustomers,
  });

  @override
  State<TransfertMobileModal> createState() => _TransfertMobileModalState();
}

class _TransfertMobileModalState extends State<TransfertMobileModal> {
  String _selectedMode = 'table';
  String? _selectedDestinationTable;
  Map<String, bool> _selectedCustomers = {};

  @override
  void initState() {
    super.initState();
    for (var customer in widget.customers) {
      _selectedCustomers[customer.id] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          // Drag handle
          Container(
            margin: EdgeInsets.only(top: 8.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.grey848584,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                Text(
                  'TRANSFERT',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(width: 24.w), // Balance for back button
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mode selection (Table/People)
                  _buildModeSelection(context),
                  SizedBox(height: 20.h),
                  // Table selection fields
                  _buildTableSelection(context),
                  SizedBox(height: 20.h),
                  // Person selection (if People mode)
                  if (_selectedMode == 'customer') ...[
                    _buildPersonSelection(context),
                    SizedBox(height: 20.h),
                  ],
                ],
              ),
            ),
          ),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildModeSelection(BuildContext context) {
    return Column(
      children: [
        _buildModeButton(context, 'Table', 'table'),
        SizedBox(
          height: 10.h,
        ),
        _buildModeButton(context, 'People', 'customer'),
      ],
    );
  }

  Widget _buildModeButton(BuildContext context, String label, String mode) {
    final isSelected = _selectedMode == mode;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMode = mode;
          _selectedDestinationTable = null;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColors.black3A3A3A,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.secondaryColor : AppColors.grey848584,
            width: isSelected ? 2.w : 1.w,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 16.w,
              height: 16.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isSelected ? AppColors.secondaryColor : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? AppColors.secondaryColor
                      : AppColors.whiteColor,
                  width: 2.w,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableSelection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // From table
        Text(
          'From table',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor,
              ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: AppColors.black3A3A3A,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.sourceTable,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                    ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.whiteColor,
                size: 20.sp,
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        // To table
        Text(
          'To table n°',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor,
              ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          value: _selectedDestinationTable,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.black3A3A3A,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.grey848584),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.grey848584),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.blue0066FF),
            ),
            suffixIcon: Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.whiteColor,
              size: 20.sp,
            ),
          ),
          dropdownColor: AppColors.black3A3A3A,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor,
              ),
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
    );
  }

  Widget _buildPersonSelection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select person to transfer',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.whiteColor,
              ),
        ),
        SizedBox(height: 12.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 3.5,
          ),
          itemCount: widget.customers.length,
          itemBuilder: (context, index) {
            final customer = widget.customers[index];
            return _buildPersonCard(context, customer);
          },
        ),
      ],
    );
  }

  Widget _buildPersonCard(BuildContext context, CustomerData customer) {
    final isSelected = _selectedCustomers[customer.id] ?? false;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCustomers[customer.id] = !isSelected;
        });
      },
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.black3A3A3A,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.secondaryColor : AppColors.grey848584,
            width: isSelected ? 2.w : 1.w,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16.r,
              backgroundColor: AppColors.grey848584,
              child: Icon(
                Icons.person,
                color: AppColors.whiteColor,
                size: 16.sp,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    customer.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.whiteColor,
                        ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${customer.total.toStringAsFixed(2)} dt',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.green4CAF50,
                        ),
                  ),
                ],
              ),
            ),
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color:
                    isSelected ? AppColors.secondaryColor : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? AppColors.secondaryColor
                      : AppColors.whiteColor,
                  width: 2.w,
                ),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      color: AppColors.whiteColor,
                      size: 14.sp,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.black212121,
        border: Border(
          top: BorderSide(color: AppColors.grey848584, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.whiteColor,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                'Cancel',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                    ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              onPressed: _canTransfer() ? _handleTransfer : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _canTransfer()
                    ? AppColors.green4CAF50
                    : AppColors.grey848584,
                foregroundColor: AppColors.whiteColor,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                'Transfert',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                    ),
              ),
            ),
          ),
        ],
      ),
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
      }
    } else {
      final selectedCustomerIds = _selectedCustomers.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toList();
      if (_selectedDestinationTable != null && selectedCustomerIds.isNotEmpty) {
        widget.onTransferCustomers(
            _selectedDestinationTable!, selectedCustomerIds);
      }
    }
  }
}
