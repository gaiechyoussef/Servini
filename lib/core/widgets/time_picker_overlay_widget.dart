import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/domain/entities/time_picker_dropdown_position.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class TimePickerOverlay extends StatefulWidget {
  final DropdownPosition position;
  final TimeOfDay initialTime;
  final VoidCallback onDismiss;
  final Function(TimeOfDay) onTimeSelected;
  final BuildContext context;

  const TimePickerOverlay({
    super.key,
    required this.position,
    required this.initialTime,
    required this.onDismiss,
    required this.onTimeSelected,
    required this.context,
  });

  @override
  State<TimePickerOverlay> createState() => _TimePickerOverlayState();
}

class _TimePickerOverlayState extends State<TimePickerOverlay> {
  late int selectedHour;
  late int selectedMinute;
  late bool isAM;

  @override
  void initState() {
    super.initState();
    selectedHour = widget.initialTime.hourOfPeriod == 0
        ? 12
        : widget.initialTime.hourOfPeriod;
    selectedMinute = widget.initialTime.minute;
    isAM = widget.initialTime.period == DayPeriod.am;
  }

  void _incrementHour() {
    setState(() {
      selectedHour = selectedHour == 12 ? 1 : selectedHour + 1;
    });
  }

  void _decrementHour() {
    setState(() {
      selectedHour = selectedHour == 1 ? 12 : selectedHour - 1;
    });
  }

  void _incrementMinute() {
    setState(() {
      selectedMinute = (selectedMinute + 10) % 60;
    });
  }

  void _decrementMinute() {
    setState(() {
      selectedMinute = selectedMinute == 0 ? 50 : selectedMinute - 10;
    });
  }

  void _onDone() {
    int hour24 = selectedHour;
    if (!isAM && selectedHour != 12) {
      hour24 += 12;
    } else if (isAM && selectedHour == 12) {
      hour24 = 0;
    }

    widget.onTimeSelected(TimeOfDay(hour: hour24, minute: selectedMinute));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: widget.onDismiss,
            child: Container(color: Colors.transparent),
          ),
        ),
        Positioned(
          left: widget.position.left,
          top: widget.position.top,
          child: Container(
            width: widget.position.width,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.read<MainAppBloc>().state.isDarkMode
                  ? AppColors.blackColor
                  : AppColors.whiteColor,
              borderRadius: AppBorderRadius.regularBorderRadius,
              border: Border.all(color: AppColors.blue64748B),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTimePicker(),
                4.h.verticalSpace,
                _buildPeriodSelector(),
                16.h.verticalSpace,
                _buildDoneButton(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker() {
    return SizedBox(
      height: 60.h,
      child: Row(
        children: [
          Expanded(
            child: _buildTimeColumn(
              value: selectedHour,
              onIncrement: _incrementHour,
              onDecrement: _decrementHour,
            ),
          ),
          Text(
            ':',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Expanded(
            child: _buildTimeColumn(
              value: selectedMinute,
              onIncrement: _incrementMinute,
              onDecrement: _decrementMinute,
              padded: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn({
    required int value,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
    bool padded = false,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onIncrement,
          child: Icon(
            Icons.keyboard_arrow_up,
            size: 18,
            color: Colors.grey[600],
          ),
        ),
        Text(
          padded ? value.toString().padLeft(2, '0') : value.toString(),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        GestureDetector(
          onTap: onDecrement,
          child: Icon(
            Icons.keyboard_arrow_down,
            size: 18,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      height: 24.h,
      decoration: BoxDecoration(
        color: context.read<MainAppBloc>().state.isDarkMode
            ? AppColors.blackColor
            : AppColors.whiteColor,
        border: Border.all(color: AppColors.blue4B72D2),
        borderRadius: AppBorderRadius.regularBorderRadius,
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildPeriodButton('AM', isAM, () {
              setState(() => isAM = true);
            }),
          ),
          Expanded(
            child: _buildPeriodButton('PM', !isAM, () {
              setState(() => isAM = false);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.blue021C771A.withValues(alpha: .1)
              : Colors.transparent,
          border: Border.all(
            color:
                isSelected ? AppColors.blue4B72D2 : AppColors.transparentColor,
          ),
        ),
        child: Center(
          child: Text(label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: isSelected
                        ? context.read<MainAppBloc>().state.isDarkMode
                            ? AppColors.whiteColor
                            : AppColors.blackColor
                        : AppColors.grey4A4A4A,
                  )),
        ),
      ),
    );
  }

  Widget _buildDoneButton() {
    return SizedBox(
      width: double.infinity,
      height: 36,
      child: ElevatedButton(
        onPressed: _onDone,
        child: Text(Localized.of(widget.context).done),
      ),
    );
  }
}
