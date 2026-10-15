import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/images/app_images.dart';

class PaymentMethodIconCellWidget extends StatelessWidget {
  const PaymentMethodIconCellWidget({
    super.key,
    required this.icon,
    this.isFullPath = false,
  });

  final String icon;
  final bool isFullPath;

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Center(
          child: SvgPicture.asset(
            isFullPath ? icon : '${AppImages.iconsFolder}/$icon',
            width: 20,
          ),
        ),
      ),
    );
  }
}
