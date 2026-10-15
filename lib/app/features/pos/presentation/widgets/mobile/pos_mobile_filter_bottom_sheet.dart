import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/pos_table_status_helper.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:flutter_svg/svg.dart';

enum FilterType { zone, status }

class PosMobileFilterBottomSheet extends StatefulWidget {
  final List<String> availableZones;
  final List<String> selectedZones;
  final List<TableStatus> selectedStatuses;

  const PosMobileFilterBottomSheet({
    super.key,
    required this.availableZones,
    this.selectedZones = const [],
    this.selectedStatuses = const [],
  });

  @override
  State<PosMobileFilterBottomSheet> createState() =>
      _PosMobileFilterBottomSheetState();
}

class _PosMobileFilterBottomSheetState extends State<PosMobileFilterBottomSheet>
    with SingleTickerProviderStateMixin {
  FilterType _currentFilterType = FilterType.zone; // Changed to zone initially
  late PageController _pageController;
  late AnimationController _animationController;

  List<String> _selectedZones = [];
  List<TableStatus> _selectedStatuses = [];

  @override
  void initState() {
    super.initState();
    _selectedZones = List.from(widget.selectedZones);
    _selectedStatuses = List.from(widget.selectedStatuses);
    _pageController =
        PageController(initialPage: 0); // Start at zone page (index 0)
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _switchFilterType(FilterType type) {
    if (_currentFilterType != type) {
      setState(() {
        _currentFilterType = type;
      });
      _pageController.animateToPage(
        type == FilterType.zone ? 0 : 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _applyFilters() {
    context.read<TableBloc>().add(FilterTablesByZone(_selectedZones));
    context.read<TableBloc>().add(FilterTablesByStatus(_selectedStatuses));
    Navigator.pop(context);
  }

  void _resetFilters() {
    setState(() {
      _selectedZones.clear();
      _selectedStatuses.clear();
    });
    context.read<TableBloc>().add(const ClearFilters());
  }

  String _getZoneFilterText() {
    if (_selectedZones.isEmpty) {
      return 'All';
    }
    if (_selectedZones.length == 1) {
      return _selectedZones.first;
    }
    return '${_selectedZones.length} selected';
  }

  String _getStatusFilterText() {
    if (_selectedStatuses.isEmpty) {
      return 'All';
    }
    if (_selectedStatuses.length == 1) {
      final statusInfo =
          POSTableStatusHelper.getStatusInfo(_selectedStatuses.first);
      return statusInfo.label;
    }
    return '${_selectedStatuses.length} selected';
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
                _buildZoneFilterContent(),
                _buildStatusFilterContent(),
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
            'Filter by Area',
            _getZoneFilterText(),
            FilterType.zone,
          ),
          SizedBox(height: 12.h),
          _buildFilterTypeButton(
            'Filter by state of table',
            _getStatusFilterText(),
            FilterType.status,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTypeButton(
      String label, String filterValue, FilterType type) {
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

  Widget _buildZoneFilterContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Area',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                ),
          ),
          SizedBox(height: 16.h),
          ...widget.availableZones.map((zone) => _buildZoneCheckbox(zone)),
        ],
      ),
    );
  }

  Widget _buildZoneCheckbox(String zone) {
    final isSelected = _selectedZones.contains(zone);
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (isSelected) {
              _selectedZones.remove(zone);
            } else {
              _selectedZones.add(zone);
            }
          });
        },
        child: Row(
          children: [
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
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                zone,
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

  Widget _buildStatusFilterContent() {
    final allStatuses = POSTableStatusHelper.getAllStatuses();

    final uniqueStatuses = <TableStatus>[];
    for (var statusInfo in allStatuses) {
      if (!uniqueStatuses.contains(statusInfo.status)) {
        uniqueStatuses.add(statusInfo.status);
      }
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Status',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: uniqueStatuses.map((status) {
              final statusInfo = POSTableStatusHelper.getStatusInfo(status);
              final isSelected = _selectedStatuses.contains(status);
              return _buildStatusChip(statusInfo, isSelected);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(TableStatusInfo statusInfo, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedStatuses.remove(statusInfo.status);
          } else {
            _selectedStatuses.add(statusInfo.status);
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? statusInfo.color : AppColors.black3A3A3A,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? statusInfo.color : AppColors.grey848584,
            width: isSelected ? 2.w : 1.w,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              statusInfo.icon,
              color: AppColors.whiteColor,
              size: 16.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              statusInfo.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor,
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
