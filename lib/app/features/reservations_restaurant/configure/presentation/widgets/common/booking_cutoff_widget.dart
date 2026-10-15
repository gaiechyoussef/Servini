import 'package:flutter/material.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

import '../../../../reservation/presentation/widgets/common/time_picker_widget.dart';

class BookingCutoffWidget extends StatelessWidget {
  final String label;
  const BookingCutoffWidget({
    Key? key,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        GestureDetector(
          onTap: () async {
            await showTimePickerWidget(context);
          },
          child: Container(
            padding: AppPaddings.allOffsetRegularPadding,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greyD0D0D0),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              '00:00',
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        )
      ],
    );
  }
}
