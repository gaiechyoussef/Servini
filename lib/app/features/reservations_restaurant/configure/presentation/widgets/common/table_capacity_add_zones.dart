import 'package:flutter/material.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class TableCapacityAddZones extends StatelessWidget {
  const TableCapacityAddZones({
    super.key,
    required this.onAddZone,
  });

  final VoidCallback onAddZone;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            Localized.of(context).add_zones,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        GestureDetector(
          onTap: onAddZone,
          child: Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greyD0D0D0),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              Localized.of(context).add,
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
      ],
    );
  }
}

