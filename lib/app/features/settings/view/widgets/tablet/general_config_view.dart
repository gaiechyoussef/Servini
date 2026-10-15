import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_bloc.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/currencies_section.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/payment_methods/view/payment_methods_section.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/taxes_section.dart';
import 'package:srp/injection_container.dart';

class GeneralConfigView extends StatelessWidget {
  const GeneralConfigView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GeneralConfigBloc>(),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.normalBorderRadius,
          border: Border.all(color: AppColors.blackE3E3E3, width: 2),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const PaymentMethodsSection(),
                    SizedBox(height: 8.h),
                    const CurrenciesSection(),
                    SizedBox(height: 20.h),
                    const TaxesSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
