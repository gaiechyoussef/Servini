import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/device_helper.dart';

void showAddServiceEstDialog(BuildContext context) {
  if (DeviceHelper.isPhone(context)) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => AddBookBloc(),
          child: const AddServiceMobileEst(),
        ),
      ),
    );
    return;
  }

  final screenWidth = MediaQuery.of(context).size.width;
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        alignment: Alignment.centerRight,
        insetPadding: EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey676767, width: 2.r),
          ),
          width: screenWidth * 0.75,
          child: BlocProvider(
            create: (_) => AddBookBloc(),
            child: const AddServiceTabletEst(),
          ),
        ),
      );
    },
  );
}

