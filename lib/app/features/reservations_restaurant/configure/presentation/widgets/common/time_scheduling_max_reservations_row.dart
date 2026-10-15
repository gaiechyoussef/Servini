import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class TimeSchedulingMaxReservationsRow extends StatelessWidget {
  const TimeSchedulingMaxReservationsRow({
    super.key,
    required this.selectedValue,
    required this.onSelected,
    this.maximumValue = 20,
  });

  final int selectedValue;
  final int maximumValue;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            Localized.of(context).maximum_daily_reservation_per_consumer,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        12.w.horizontalSpace,
        GestureDetector(
          onTap: () => _showPicker(context),
          child: Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greyD0D0D0),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              selectedValue.toString().padLeft(2, '0'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
      ],
    );
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      Localized.of(context)
                          .maximum_daily_reservation_per_consumer,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(
                color: Color(0xFFD0D0D0),
                thickness: 1,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: maximumValue + 1,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedValue;
                    return ListTile(
                      title: Text(
                        index.toString().padLeft(2, '0'),
                        style: Theme.of(context).textTheme.displayMedium,
                        textAlign: TextAlign.center,
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle,
                            )
                          : null,
                      onTap: () {
                        onSelected(index);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
