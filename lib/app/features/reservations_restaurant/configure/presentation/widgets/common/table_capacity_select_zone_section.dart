import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class TableCapacitySelectZoneSection extends StatelessWidget {
  const TableCapacitySelectZoneSection({
    super.key,
    required this.state,
    required this.bloc,
  });

  final TableCapacityState state;
  final TableCapacityBloc bloc;

  @override
  Widget build(BuildContext context) {
    final selectedZoneName = state.selectedZone?.name;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Localized.of(context).select_zone_of_reservation,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (selectedZoneName != null) ...[
                8.h.verticalSpace,
                Text(
                  selectedZoneName.isEmpty
                      ? Localized.of(context).add_zones
                      : selectedZoneName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.orangeFF4B26,
                      ),
                ),
              ],
            ],
          ),
        ),
        GestureDetector(
          onTap: () => _showZoneSelectionBottomSheet(context),
          child: Container(
            padding: AppPaddings.allOffsetMediumPadding,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.greyD0D0D0),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            child: Text(
              Localized.of(context).select,
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
      ],
    );
  }

  void _showZoneSelectionBottomSheet(BuildContext context) {
    if (state.zones.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(Localized.of(context).add_zones),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20.r),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: AppPaddings.allOffsetMediumPadding,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      Localized.of(context).select_zone_of_reservation,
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
                color: AppColors.greyD0D0D0,
                thickness: 1,
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.zones.length,
                  itemBuilder: (context, index) {
                    final zone = state.zones[index];
                    final zoneName = zone.name.isEmpty
                        ? '${Localized.of(context).add_zones} ${index + 1}'
                        : zone.name;
                    final isSelected = state.selectedZoneId == zone.id;

                    return ListTile(
                      title: Text(
                        zoneName,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle,
                              color: AppColors.orangeFF4B26,
                            )
                          : null,
                      onTap: () {
                        bloc.add(SelectZoneEvent(zoneId: zone.id));
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
              20.h.verticalSpace,
            ],
          ),
        );
      },
    );
  }
}
