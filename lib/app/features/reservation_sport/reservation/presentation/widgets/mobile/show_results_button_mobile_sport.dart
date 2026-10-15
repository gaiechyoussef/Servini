import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/generated/l10n.dart';

class ShowResultsButtonMobileSport extends StatelessWidget {
  final VoidCallback onPressed;

  const ShowResultsButtonMobileSport({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          fixedSize: Size(double.infinity, 50.h),
        ),
        child: Text(Localized.of(context).show_results),
      ),
    );
  }
}

