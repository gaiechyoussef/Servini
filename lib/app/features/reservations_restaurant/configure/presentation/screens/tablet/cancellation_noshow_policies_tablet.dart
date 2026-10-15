import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class CancellationNoshowPolicies extends StatelessWidget {
  const CancellationNoshowPolicies({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CancellationPoliciesBloc(),
      child: BlocBuilder<CancellationPoliciesBloc, CancellationPoliciesState>(
        builder: (context, state) {
          final bloc = context.read<CancellationPoliciesBloc>();
          return Container(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              children: [
                CancellationAutoBlacklistToggle(
                  isEnabled: state.isAutoBlacklistEnabled,
                  onChanged: (value) =>
                      bloc.add(ToggleAutoBlacklistEvent(isEnabled: value)),
                ),
                16.h.verticalSpace,
                CancellationNoShowThresholdRowTablet(
                  isEnabled: state.isAutoBlacklistEnabled,
                  noShowThreshold: state.noShowThreshold,
                  onChanged: (value) =>
                      bloc.add(SetNoShowThresholdEvent(threshold: value)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
