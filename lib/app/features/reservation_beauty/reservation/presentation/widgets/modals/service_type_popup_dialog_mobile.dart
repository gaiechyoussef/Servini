import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

void showServiceTypePopupDialogMobile(BuildContext context) {
  final reservationBloc = context.read<HomeBookBloc>();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    builder: (bottomSheetContext) {
      return BlocProvider.value(
        value: reservationBloc,
        child: const _ServiceTypePopupMobile(),
      );
    },
  );
}

class _ServiceTypePopupMobile extends StatefulWidget {
  const _ServiceTypePopupMobile();

  @override
  State<_ServiceTypePopupMobile> createState() =>
      _ServiceTypePopupMobileState();
}

class _ServiceTypePopupMobileState extends State<_ServiceTypePopupMobile> {
  String selectedType = Localized.current.service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          width: double.infinity,
          padding: AppPaddings.allOffsetLargePadding,
          decoration: const BoxDecoration(
            color: AppColors.greyD0D0D0,
            borderRadius: BorderRadius.vertical(
              top: AppBorderRadius.largeRadius,
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 8,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 48.w,
                  height: 4.h,
                  decoration: const BoxDecoration(
                    color: AppColors.greyD0D0D0,
                    borderRadius: AppBorderRadius.smallBorderRadius,
                  ),
                ),
              ),
              16.h.verticalSpace,
              Text(
                Localized.of(context)
                    .What_types_of_services_do_you_typically_book,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.black080D1C,
                ),
                textAlign: TextAlign.center,
              ),
              20.h.verticalSpace,
              _buildRadioOption(Localized.of(context).service),
              12.h.verticalSpace,
              _buildRadioOption(Localized.of(context).pack),
              24.h.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(Localized.of(context).cancel),
                    ),
                  ),
                  12.w.horizontalSpace,
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final reservationBloc = context.read<HomeBookBloc>();
                        Navigator.of(context).pop();
                        if (selectedType == Localized.of(context).service) {
                          reservationBloc.add(const OpenHomeAddService());
                        } else {
                          reservationBloc.add(const OpenHomeAddPack());
                        }
                      },
                      child: Text(Localized.of(context).book),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRadioOption(String option) {
    final theme = Theme.of(context);
    final isSelected = selectedType == option;
    return InkWell(
      onTap: () {
        setState(() {
          selectedType = option;
        });
      },
      child: Container(
        padding: AppPaddings.allOffsetMediumPadding,
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.normalBorderRadius,
          border: Border.all(
            color: isSelected ? AppColors.green0B8A00 : AppColors.greyD0D0D0,
            width: 1.5.r,
          ),
          color: isSelected
              ? AppColors.green0B8A00.withOpacity(0.08)
              : AppColors.greyD0D0D0,
        ),
        child: Row(
          children: [
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      isSelected ? AppColors.green0B8A00 : AppColors.grey676767,
                  width: 2.r,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10.w,
                        height: 10.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.green0B8A00,
                        ),
                      ),
                    )
                  : null,
            ),
            12.w.horizontalSpace,
            Expanded(
              child: Text(
                option,
                style: theme.textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
