import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:srp/app/features/transaction/presentation/widgets/transaction_date_picker_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';
import 'package:intl/intl.dart';

enum FilterType { date, type }

class MobileTransactionFilterBottomSheet extends StatefulWidget {
  final DateTime? startDate;
  final DateTime? endDate;
  final TransactionType? selectedType;
  final String? selectedZone;
  final Function(DateTime?, DateTime?, TransactionType?, String?) onApply;

  const MobileTransactionFilterBottomSheet({
    super.key,
    this.startDate,
    this.endDate,
    this.selectedType,
    this.selectedZone,
    required this.onApply,
  });

  @override
  State<MobileTransactionFilterBottomSheet> createState() =>
      _MobileTransactionFilterBottomSheetState();
}

class _MobileTransactionFilterBottomSheetState
    extends State<MobileTransactionFilterBottomSheet>
    with SingleTickerProviderStateMixin {
  FilterType _currentFilterType = FilterType.date;
  late PageController _pageController;

  DateTime? _startDate;
  DateTime? _endDate;
  TransactionType? _selectedType;
  String? _selectedZone;

  @override
  void initState() {
    super.initState();
    _startDate = widget.startDate;
    _endDate = widget.endDate;
    _selectedType = widget.selectedType;
    _selectedZone = widget.selectedZone ?? 'all';
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _switchFilterType(FilterType type) {
    if (_currentFilterType != type) {
      setState(() {
        _currentFilterType = type;
      });
      _pageController.animateToPage(
        type == FilterType.date ? 0 : 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _applyFilters() {
    widget.onApply(_startDate, _endDate, _selectedType, _selectedZone);
    Navigator.pop(context);
  }

  void _resetFilters() {
    setState(() {
      _startDate = null;
      _endDate = null;
      _selectedType = null;
      _selectedZone = 'all';
    });
  }

  String _getDateFilterText() {
    if (_startDate == null && _endDate == null) {
      return 'All';
    }
    if (_startDate != null && _endDate != null) {
      return '${DateFormat('dd MMM').format(_startDate!)} - ${DateFormat('dd MMM').format(_endDate!)}';
    }
    if (_startDate != null) {
      return 'From ${DateFormat('dd MMM').format(_startDate!)}';
    }
    return 'To ${DateFormat('dd MMM').format(_endDate!)}';
  }

  String _getTypeFilterText() {
    if (_selectedType == null) {
      return 'All';
    }
    switch (_selectedType!) {
      case TransactionType.dineIn:
        return Localized.of(context).dine_in;
      case TransactionType.takeAway:
        return Localized.of(context).take_away;
      case TransactionType.delivery:
        return Localized.of(context).delivery;
      case TransactionType.quickOrder:
        return Localized.of(context).quick_order;
      case TransactionType.cancellation:
        return Localized.of(context).cancellation;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 8.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.grey848584,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          _buildHeader(),
          _buildFilterTypeSelector(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildDateFilterContent(),
                _buildTypeFilterContent(),
              ],
            ),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Filter',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
          GestureDetector(
            onTap: _resetFilters,
            child: Text(
              'Reset',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primaryColor,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTypeSelector() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        children: [
          _buildFilterTypeButton(
            'Filter by Date',
            _getDateFilterText(),
            FilterType.date,
          ),
          SizedBox(height: 12.h),
          _buildFilterTypeButton(
            'Filter by Type',
            _getTypeFilterText(),
            FilterType.type,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTypeButton(
    String label,
    String filterValue,
    FilterType type,
  ) {
    final isSelected = _currentFilterType == type;
    return GestureDetector(
      onTap: () => _switchFilterType(type),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(width: 1.w, color: AppColors.grey848584),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isSelected
                        ? AppColors.secondaryColor
                        : AppColors.whiteColor,
                  ),
            ),
            Text(
              filterValue,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isSelected
                        ? AppColors.secondaryColor
                        : AppColors.whiteColor,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateFilterContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Date Range',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                ),
          ),
          SizedBox(height: 16.h),
          TransactionDatePickerWidget(
            label: 'From Date',
            date: _startDate,
            onDateSelected: (date) {
              setState(() {
                _startDate = date;
              });
            },
          ),
          SizedBox(height: 16.h),
          TransactionDatePickerWidget(
            label: 'To Date',
            date: _endDate,
            onDateSelected: (date) {
              setState(() {
                _endDate = date;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTypeFilterContent() {
    final types = [
      TransactionType.dineIn,
      TransactionType.takeAway,
      TransactionType.delivery,
      TransactionType.quickOrder,
      TransactionType.cancellation,
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Transaction Type',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                ),
          ),
          SizedBox(height: 16.h),
          ...types.map((type) => _buildTypeCheckbox(type)),
        ],
      ),
    );
  }

  Widget _buildTypeCheckbox(TransactionType type) {
    final isSelected = _selectedType == type;
    String label;
    switch (type) {
      case TransactionType.dineIn:
        label = Localized.of(context).dine_in;
        break;
      case TransactionType.takeAway:
        label = Localized.of(context).take_away;
        break;
      case TransactionType.delivery:
        label = Localized.of(context).delivery;
        break;
      case TransactionType.quickOrder:
        label = Localized.of(context).quick_order;
        break;
      case TransactionType.cancellation:
        label = Localized.of(context).cancellation;
        break;
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedType = isSelected ? null : type;
          });
        },
        child: Row(
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: isSelected
                    ? AppColors.secondaryColor
                    : Colors.transparent,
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
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.black212121,
        border: Border(
          top: BorderSide(color: AppColors.grey848584, width: 1),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _applyFilters,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue0066FF,
            foregroundColor: AppColors.whiteColor,
            padding: EdgeInsets.symmetric(vertical: 14.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          child: Text(
            'Show results',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.whiteColor,
                ),
          ),
        ),
      ),
    );
  }
}

