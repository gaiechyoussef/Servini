import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class CancellationNoShowPoliciesMobilePage extends StatelessWidget {
  const CancellationNoShowPoliciesMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CancellationPoliciesBloc(),
      child: BlocBuilder<CancellationPoliciesBloc, CancellationPoliciesState>(
        builder: (context, state) {
          final bloc = context.read<CancellationPoliciesBloc>();
          return Scaffold(
            body: Container(
              padding: AppPaddings.allOffsetMediumPadding,
              decoration: const BoxDecoration(
                color: AppColors.transparentColor,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CancellationAutoBlacklistToggle(
                      isEnabled: state.isAutoBlacklistEnabled,
                      onChanged: (value) => bloc.add(
                        ToggleAutoBlacklistEvent(isEnabled: value),
                      ),
                    ),
                    20.h.verticalSpace,
                    CancellationNoShowThresholdSelector(
                      isEnabled: state.isAutoBlacklistEnabled,
                      noShowThreshold: state.noShowThreshold,
                      onChanged: (value) => bloc.add(
                        SetNoShowThresholdEvent(threshold: value),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
