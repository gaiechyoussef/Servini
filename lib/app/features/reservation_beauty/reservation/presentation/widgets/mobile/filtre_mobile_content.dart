import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class ReservationEstFilterMobileContent extends StatefulWidget {
  const ReservationEstFilterMobileContent({super.key});

  @override
  State<ReservationEstFilterMobileContent> createState() =>
      _ReservationEstFilterMobileContentState();
}

class _ReservationEstFilterMobileContentState
    extends State<ReservationEstFilterMobileContent> {
  List<ReservationStatus> selectedStatuses = [];
  bool showStatusFilter = false;
  bool showDateFilter = false;
  late DateFilterHelper dateFilterHelper;

  @override
  void initState() {
    super.initState();
    dateFilterHelper = DateFilterHelper();
    final blocState = context.read<HomeBookBloc>().state;
    if (blocState is HomeBookLoaded) {
      selectedStatuses = List<ReservationStatus>.from(blocState.selectedStatuses);
      dateFilterHelper.selectFilter(blocState.dateFilterType);
      if (blocState.dateFilterType == DateFilterType.custom &&
          blocState.customDateRange != null) {
        _prefillCustomDates(blocState.customDateRange!);
      }
    }
    
  }

  @override
  void dispose() {
    dateFilterHelper.dispose();
    super.dispose();
  }

  void _prefillCustomDates(DateTimeRange range) {
    if (!dateFilterHelper.showCustomDateInputs) {
      dateFilterHelper.toggleCustomDateInputs();
    }
    dateFilterHelper.updateDate(range.start, true);
    dateFilterHelper.updateDate(range.end, false);
  }

  void selectAllStatuses() {
    setState(() {
      if (selectedStatuses.length == ReservationStatus.values.length) {
        selectedStatuses = [];
      } else {
        selectedStatuses = List<ReservationStatus>.from(ReservationStatus.values);
        showStatusFilter = true;
      }
    });
    _applyAllFilters();
  }

  void resetFilters() {
    setState(() {
      selectedStatuses = [];
      showStatusFilter = false;
      showDateFilter = false;
      dateFilterHelper.reset();
    });

    context.read<HomeBookBloc>().add(const ResetHomeReservationFilters());
  }

  void _toggleStatusFilter() {
    setState(() {
      showStatusFilter = !showStatusFilter;
      if (showStatusFilter) showDateFilter = false;
    });
  }

  void _toggleDateFilter() {
    setState(() {
      showDateFilter = !showDateFilter;
      if (showDateFilter) showStatusFilter = false;
    });
  }

  void _toggleStatusSelection(ReservationStatus status) {
    setState(() {
      if (selectedStatuses.contains(status)) {
        selectedStatuses.remove(status);
      } else {
        selectedStatuses.add(status);
      }
    });
    _applyAllFilters();
  }

  void _applyAllFilters() {
    context.read<HomeBookBloc>().add(
          ApplyHomeReservationFilters(
            statuses: selectedStatuses,
            dateFilterType: dateFilterHelper.selectedFilter,
            customDateRange: dateFilterHelper.selectedDateRange,
          ),
        );
  }

  void _onDateFilterChanged() {
    setState(() {});
    _applyAllFilters();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBookBloc, HomeBookState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: AppBorderRadius.mediumBorderRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FiltreDragHandleMobileEst(),
              Padding(
                padding: AppPaddings.allOffsetRegularPadding,
                child: Column(
                  children: [
                    12.h.verticalSpace,
                    FiltreHeaderMobileEst(onReset: resetFilters),
                    12.h.verticalSpace,
                    const Divider(color: AppColors.grey616161),
                    StatusFilterSectionMobileEst(
                      showStatusFilter: showStatusFilter,
                      selectedStatuses: selectedStatuses,
                      onToggle: _toggleStatusFilter,
                      onSelectAll: selectAllStatuses,
                      onStatusToggled: _toggleStatusSelection,
                    ),
                    12.h.verticalSpace,
                    const Divider(color: AppColors.grey616161),
                    DateFilterSectionMobileEst(
                      showDateFilter: showDateFilter,
                      onToggle: _toggleDateFilter,
                      onResetAll: () {
                        setState(() {
                          dateFilterHelper.reset();
                        });
                        _applyAllFilters();
                      },
                      dateFilterHelper: dateFilterHelper,
                      onDateFilterChanged: _onDateFilterChanged,
                    ),
                    30.h.verticalSpace,
                    ShowResultsButtonMobileEst(
                      onPressed: () {
                        _applyAllFilters();
                        Navigator.pop(context);
                      },
                    ),
                    20.h.verticalSpace,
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
