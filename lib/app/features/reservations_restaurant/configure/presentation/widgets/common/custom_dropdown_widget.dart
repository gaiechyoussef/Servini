import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class CustomDropdownWidget extends StatelessWidget {
  final int value;
  final List<int> items;
  final ValueChanged<int> onChanged;
  final bool padWithZero;

  const CustomDropdownWidget({
    Key? key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.padWithZero = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allOffsetSmallPadding,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.greyD0D0D0),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: DropdownButton<int>(
        value: value,
        style: Theme.of(context).textTheme.displayMedium,
        isExpanded: false,
        underline: const SizedBox(),
        items: items.map((item) {
          return DropdownMenuItem<int>(
            value: item,
            child: Text(
              padWithZero ? item.toString().padLeft(2, '0') : item.toString(),
            ),
          );
        }).toList(),
        onChanged: (val) => onChanged(val!),
      ),
    );
  }
}
