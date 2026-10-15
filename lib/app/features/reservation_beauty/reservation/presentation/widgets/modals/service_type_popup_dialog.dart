import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

void showServiceTypePopupDialog(BuildContext context) {
  final reservationBloc = context.read<HomeBookBloc>();
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return BlocProvider.value(
        value: reservationBloc,
        child: Dialog(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.grey676767),
              borderRadius: AppBorderRadius.mediumBorderRadius,
            ),
            width: 500.w,
            height: 250.h,
            child: const ServiceTypePopup(),
          ),
        ),
      );
    },
  );
}

class ServiceTypePopup extends StatefulWidget {
  const ServiceTypePopup({super.key});

  @override
  State<ServiceTypePopup> createState() => _ServiceTypePopupState();
}

class _ServiceTypePopupState extends State<ServiceTypePopup> {
  String selectedType = Localized.current.service;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPaddings.allOffsetMediumPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                  Localized.of(context)
                      .What_types_of_services_do_you_typically_book,
                  style: Theme.of(context).textTheme.displayMedium),
            ),
            36.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildRadioOption(Localized.of(context).service),
                40.w.horizontalSpace,
                _buildRadioOption(Localized.of(context).pack),
              ],
            ),
            36.h.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      Localized.of(context).cancel,
                    ),
                  ),
                ),
                16.w.horizontalSpace,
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
                    child: Text(
                      Localized.of(context).book,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioOption(String option) {
    final isSelected = selectedType == option;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = option;
        });
      },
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
          Text(
            option,
            style: Theme.of(context).textTheme.displayMedium,
          )
        ],
      ),
    );
  }
}

