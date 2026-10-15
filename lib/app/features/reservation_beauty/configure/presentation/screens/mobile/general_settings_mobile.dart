import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsBeautyMobilePage extends StatefulWidget {
  const GeneralSettingsBeautyMobilePage({
    super.key,
    required this.onBackToSidebar,
  });

  final VoidCallback onBackToSidebar;

  @override
  State<GeneralSettingsBeautyMobilePage> createState() =>
      _GeneralSettingsBeautyMobilePageState();
}

class _GeneralSettingsBeautyMobilePageState
    extends State<GeneralSettingsBeautyMobilePage> {
  final List<int> _modificationOptions = const [15, 30, 45, 60, 90, 120];
  final List<int> _cancellationOptions = const [15, 30, 45, 60, 90, 120];
  final List<int> _depositOptions = const [10, 15, 20, 25, 30, 40, 50];
  final TextEditingController _cancellationPolicyController =
      TextEditingController();
  final FocusNode _cancellationPolicyFocusNode = FocusNode();

  @override
  void dispose() {
    _cancellationPolicyController.dispose();
    _cancellationPolicyFocusNode.dispose();
    super.dispose();
  }

  void _syncCancellationPolicy(BeautyGeneralSettingsState state) {
    if (_cancellationPolicyController.text !=
        state.cancellationPolicyMessage) {
      _cancellationPolicyController.value = TextEditingValue(
        text: state.cancellationPolicyMessage,
        selection: TextSelection.collapsed(
          offset: state.cancellationPolicyMessage.length,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BeautyGeneralSettingsBloc(),
      child: BlocBuilder<BeautyGeneralSettingsBloc, BeautyGeneralSettingsState>(
        builder: (context, state) {
          _syncCancellationPolicy(state);
          final bloc = context.read<BeautyGeneralSettingsBloc>();
          return Scaffold(
            body: SingleChildScrollView(
              padding: AppPaddings.allOffsetMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BeautySwitchRow(
                    label: Localized.of(context).enable_disable_reservations,
                    value: state.isReservationEnabled,
                    onChanged: (val) => bloc.add(
                      BeautyToggleReservationEvent(isEnabled: val),
                    ),
                  ),
                  24.h.verticalSpace,
                  IgnorePointer(
                    ignoring: !state.isReservationEnabled,
                    child: Opacity(
                      opacity: state.isReservationEnabled ? 1.0 : 0.5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GeneralSettingsGroupSectionMobile(
                            groupReservationsEnabled:
                                state.groupReservationsEnabled,
                            modificationLimitMinutes:
                                state.modificationLimitMinutes,
                            cancellationLimitMinutes:
                                state.cancellationLimitMinutes,
                            modificationOptions: _modificationOptions,
                            cancellationOptions: _cancellationOptions,
                            cancellationPolicyController:
                                _cancellationPolicyController,
                            cancellationPolicyFocusNode:
                                _cancellationPolicyFocusNode,
                            onGroupReservationsChanged: (val) => bloc.add(
                              BeautyToggleGroupReservationsEvent(
                                isEnabled: val,
                              ),
                            ),
                            onModificationLimitChanged: (val) => bloc.add(
                              BeautySetModificationLimitEvent(minutes: val),
                            ),
                            onCancellationLimitChanged: (val) => bloc.add(
                              BeautySetCancellationLimitEvent(minutes: val),
                            ),
                            onCancellationPolicyChanged: (value) => bloc.add(
                              BeautyCancellationPolicyChanged(
                                message: value,
                              ),
                            ),
                          ),
                          20.h.verticalSpace,
                          GeneralSettingsDepositSectionMobile(
                            depositRequired: state.depositRequired,
                            depositPercentage: state.depositPercentage,
                            depositOptions: _depositOptions,
                            autoRefundEnabled: state.autoRefundEnabled,
                            onDepositToggle: (val) => bloc.add(
                              BeautyToggleDepositRequiredEvent(
                                isRequired: val,
                              ),
                            ),
                            onDepositPercentageChanged: (val) => bloc.add(
                              BeautySetDepositPercentageEvent(
                                percentage: val,
                              ),
                            ),
                            onAutoRefundToggle: (val) => bloc.add(
                              BeautyToggleAutoRefundEvent(isEnabled: val),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

}
