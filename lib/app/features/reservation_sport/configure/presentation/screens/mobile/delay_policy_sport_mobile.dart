import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class DelayPolicySportMobilePage extends StatefulWidget {
  const DelayPolicySportMobilePage({
    super.key,
    required this.onBackToSidebar,
  });

  final VoidCallback onBackToSidebar;

  @override
  State<DelayPolicySportMobilePage> createState() =>
      _DelayPolicySportMobilePageState();
}

class _DelayPolicySportMobilePageState
    extends State<DelayPolicySportMobilePage> {
  static const List<int> _bufferOptions = [0, 5, 10, 15, 20, 30];
  static const List<int> _depositOptions = [10, 15, 20, 25, 30, 40, 50];

  void _syncControllers(
    SportDelayPolicyState state,
    SportDelayPolicyBloc bloc,
  ) {
    _updateController(bloc.autoCancelController, state.autoCancelDelay);
    _updateController(
        bloc.confirmationMessageController, state.confirmationMessage);
  }

  void _updateController(TextEditingController controller, String text) {
    if (controller.text != text) {
      controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SportDelayPolicyBloc(),
      child: BlocBuilder<SportDelayPolicyBloc, SportDelayPolicyState>(
        builder: (context, state) {
          final bloc = context.read<SportDelayPolicyBloc>();
          _syncControllers(state, bloc);

          return Scaffold(
            body: SingleChildScrollView(
              padding: AppPaddings.allOffsetMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SportDropdownRow(
                    label: Localized.of(context)
                        .sport_buffer_between_sessions_label,
                    value: state.bufferMinutes,
                    items: _bufferOptions,
                    onChanged: (value) =>
                        bloc.add(SportBufferChanged(minutes: value)),
                    suffix: Localized.of(context).sport_minutes_suffix,
                  ),
                  20.h.verticalSpace,
                  SportSwitchRow(
                    label: Localized.of(context).sport_deposit_required_label,
                    value: state.depositRequired,
                    onChanged: (value) => bloc
                        .add(SportDepositRequiredToggled(isRequired: value)),
                  ),
                  20.h.verticalSpace,
                  SportDropdownRow(
                    label: Localized.of(context).sport_deposit_percentage_label,
                    value: state.depositPercentage,
                    items: _depositOptions,
                    onChanged: (value) => bloc.add(
                      SportDepositPercentageChanged(percentage: value),
                    ),
                    suffix: '%',
                    isDisabled: !state.depositRequired,
                    padWithZero: false,
                  ),
                  20.h.verticalSpace,
                  SportSwitchRow(
                    label: Localized.of(context).sport_auto_refund_label,
                    value: state.autoRefundEnabled,
                    onChanged: (value) =>
                        bloc.add(SportAutoRefundToggled(isEnabled: value)),
                  ),
                  20.h.verticalSpace,
                  _buildConfirmationModeRow(
                      context, state, bloc, Localized.of(context)),
                  20.h.verticalSpace,
                  InputTextField(
                    controller: bloc.autoCancelController,
                    focusNode: bloc.autoCancelFocusNode,
                    hintText: Localized.of(context)
                        .sport_auto_cancel_after_delay_label,
                    label: Localized.of(context)
                        .sport_auto_cancel_after_delay_label,
                    withLabel: false,
                    keyboardType: TextInputType.text,
                    onChanged: (value) =>
                        bloc.add(SportAutoCancelDelayChanged(value: value)),
                  ),
                  20.h.verticalSpace,
                  _buildConfirmationMessageField(bloc, Localized.of(context)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildConfirmationModeRow(
    BuildContext context,
    SportDelayPolicyState state,
    SportDelayPolicyBloc bloc,
    Localized l10n,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            l10n.sport_confirmation_mode_label,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        Container(
          padding: AppPaddings.allOffsetSmallPadding,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.greyD0D0D0),
            borderRadius: AppBorderRadius.mediumBorderRadius,
          ),
          child: DropdownButton<SportConfirmationMode>(
            value: state.confirmationMode,
            isExpanded: false,
            underline: const SizedBox(),
            style: Theme.of(context).textTheme.displayMedium,
            items: SportConfirmationMode.values.map((mode) {
              return DropdownMenuItem<SportConfirmationMode>(
                value: mode,
                child: Text(_confirmationModeLabel(mode, l10n)),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                bloc.add(SportConfirmationModeChanged(mode: value));
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmationMessageField(
    SportDelayPolicyBloc bloc,
    Localized l10n,
  ) {
    return InputTextField(
      controller: bloc.confirmationMessageController,
      focusNode: bloc.confirmationMessageFocusNode,
      hintText: l10n.sport_custom_confirmation_message_hint,
      label: l10n.sport_custom_confirmation_message_hint,
      withLabel: false,
      keyboardType: TextInputType.text,
      maxLines: 2,
      minLines: 2,
      onChanged: (value) =>
          bloc.add(SportConfirmationMessageChanged(message: value)),
    );
  }

  String _confirmationModeLabel(SportConfirmationMode mode, Localized l10n) {
    switch (mode) {
      case SportConfirmationMode.automatic:
        return l10n.sport_confirmation_mode_automatic;
      case SportConfirmationMode.manual:
        return l10n.sport_confirmation_mode_manual;
    }
  }
}
