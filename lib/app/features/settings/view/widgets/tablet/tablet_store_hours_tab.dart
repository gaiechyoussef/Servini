import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_state.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/time_field.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class BusinessHoursTab extends StatelessWidget {
  const BusinessHoursTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<StoreManagementBloc>(),
      child: BlocConsumer<StoreManagementBloc, StoreManagementState>(
        listener: (context, state) {
          if (state is BusinessHoursState && state.activeTimeField == null) {
            context.read<StoreManagementBloc>().removeOverlay();
          }
        },
        builder: (context, state) {
          if (state is! BusinessHoursState) {
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(
                          context,
                          Localized.of(context).general_hours,
                          state.generalHours,
                          (value) => context
                              .read<StoreManagementBloc>()
                              .add(ToggleGeneralHoursEvent(value)),
                        ),
                        if (state.generalHours) ...[
                          SizedBox(height: 12.h),
                          _buildGeneralHoursTable(context, state),
                          SizedBox(height: 12.h),
                        ],
                        _buildSectionHeader(
                          context,
                          Localized.of(context).hours_per_day,
                          state.hoursPerDay,
                          (value) => context
                              .read<StoreManagementBloc>()
                              .add(ToggleHoursPerDayEvent(value)),
                        ),
                        if (state.hoursPerDay) ...[
                          SizedBox(height: 12.h),
                          _buildDailyHoursTable(context, state),
                          SizedBox(height: 12.h),
                        ],
                        SizedBox(height: 12.h),
                      ],
                    ),
                  ),
                ),
                _buildActionButtons(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(),
        ),
        AppSwitchWidget(
          isActive: value,
          switchValueUpdated: onChanged,
        ),
      ],
    );
  }

  Widget _buildGeneralHoursTable(
      BuildContext context, BusinessHoursState state) {
    return DataTableWidget(
      columnWidths: {
        0: FixedColumnWidth(180.w),
        1: FixedColumnWidth(100.w),
        2: FixedColumnWidth(215.w),
        3: FixedColumnWidth(74.w),
        4: FixedColumnWidth(215.w),
      },
      items: [
        TableRow(
          children: [
            _buildTableCell(context, Localized.of(context).all_days),
            _buildTableCell(context, Localized.of(context).from,
                centered: true),
            _buildTimeFieldCell(
              context,
              state.generalFromTime,
              isFrom: true,
              day: 'general',
              isActive: state.activeTimeField == 'general_from',
            ),
            _buildTableCell(context, Localized.of(context).to, centered: true),
            _buildTimeFieldCell(
              context,
              state.generalToTime,
              isFrom: false,
              day: 'general',
              isActive: state.activeTimeField == 'general_to',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDailyHoursTable(BuildContext context, BusinessHoursState state) {
    return DataTableWidget(
      columnWidths: {
        0: FixedColumnWidth(180.w),
        1: FixedColumnWidth(100.w),
        2: FixedColumnWidth(220.w),
        3: FixedColumnWidth(74.w),
        4: FixedColumnWidth(220.w),
      },
      items: state.dayToggles.entries.map((entry) {
        final day = entry.key;
        final isEnabled = entry.value;

        return TableRow(
          children: [
            _buildDayToggleCell(context, day, isEnabled),
            _buildTableCell(
              context,
              Localized.of(context).from,
              centered: true,
            ),
            _buildTimeFieldCell(
              context,
              state.fromTimes[day]!,
              isFrom: true,
              day: day,
              isActive: state.activeTimeField == '${day}_from',
            ),
            _buildTableCell(context, Localized.of(context).to, centered: true),
            _buildTimeFieldCell(
              context,
              state.toTimes[day]!,
              isFrom: false,
              day: day,
              isActive: state.activeTimeField == '${day}_to',
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildTableCell(
    BuildContext context,
    String text, {
    bool centered = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall,
        textAlign: centered ? TextAlign.center : TextAlign.start,
      ),
    );
  }

  Widget _buildDayToggleCell(BuildContext context, String day, bool isEnabled) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Row(
        children: [
          AppSwitchWidget(
            isActive: isEnabled,
            switchValueUpdated: (value) => context
                .read<StoreManagementBloc>()
                .add(ToggleDayEvent(day, value)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text(
              day,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeFieldCell(
    BuildContext context,
    TimeOfDay time, {
    required bool isFrom,
    required String day,
    required bool isActive,
  }) {
    final bloc = context.read<StoreManagementBloc>();
    final fieldKey = '${day}_${isFrom ? 'from' : 'to'}';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Align(
        alignment: Alignment.center,
        child: TimeField(
          time: time,
          isFrom: isFrom,
          day: day,
          onTap: (key, globalKey) {
            if (isActive) {
              bloc.add(const SetActiveTimeFieldEvent(null));
              return;
            }
            bloc.add(SetActiveTimeFieldEvent(fieldKey));
            WidgetsBinding.instance.addPostFrameCallback((_) {
              bloc.add(ShowTimePickerEvent(
                context: context,
                time: time,
                isFrom: isFrom,
                day: day,
                fieldKey: fieldKey,
                fieldGlobalKey: globalKey,
              ));
            });
          },
          timeFieldKeys: bloc.timeFieldKeys,
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final bloc = context.read<StoreManagementBloc>();

    return Row(
      children: [
        SizedBox(height: 24.h),
        Expanded(
          child: SizedBox(
            height: 50.h,
            child: OutlinedButton(
              onPressed: () => bloc.add(const CancelBusinessHoursEvent()),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Colors.white,
              ),
              child: Text(
                Localized.of(context).cancel,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SizedBox(
            height: 50.h,
            child: ElevatedButton(
              onPressed: () => bloc.add(const SaveBusinessHoursEvent()),
              child: Text(Localized.of(context).save),
            ),
          ),
        ),
      ],
    );
  }
}
