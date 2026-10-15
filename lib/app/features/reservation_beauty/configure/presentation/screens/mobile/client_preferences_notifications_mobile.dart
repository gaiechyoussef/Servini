import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class ClientPreferencesNotificationsBeautyMobilePage extends StatefulWidget {
  const ClientPreferencesNotificationsBeautyMobilePage({
    super.key,
    required this.onBackToSidebar,
  });

  final VoidCallback onBackToSidebar;

  @override
  State<ClientPreferencesNotificationsBeautyMobilePage> createState() =>
      _ClientPreferencesNotificationsBeautyMobilePageState();
}

class _ClientPreferencesNotificationsBeautyMobilePageState
    extends State<ClientPreferencesNotificationsBeautyMobilePage> {
  final TextEditingController _reminderMessageController =
      TextEditingController();
  final FocusNode _reminderMessageFocusNode = FocusNode();

  final TextEditingController _cancelMessageController =
      TextEditingController();
  final FocusNode _cancelMessageFocusNode = FocusNode();

  final TextEditingController _vipBenefitController = TextEditingController();
  final FocusNode _vipBenefitFocusNode = FocusNode();

  final List<int> _blockOptions = const [1, 2, 3, 4, 5];

  @override
  void dispose() {
    _reminderMessageController.dispose();
    _cancelMessageController.dispose();
    _vipBenefitController.dispose();
    _reminderMessageFocusNode.dispose();
    _cancelMessageFocusNode.dispose();
    _vipBenefitFocusNode.dispose();
    super.dispose();
  }

  void _syncControllers(
    BeautyClientPreferencesNotificationsState state,
  ) {
    _updateController(_reminderMessageController, state.reminderMessage);
    _updateController(_cancelMessageController, state.cancelMessage);
    _updateController(_vipBenefitController, state.vipBenefitsDescription);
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
      create: (_) => BeautyClientPreferencesNotificationsBloc(),
      child: BlocBuilder<BeautyClientPreferencesNotificationsBloc,
          BeautyClientPreferencesNotificationsState>(
        builder: (context, state) {
          _syncControllers(state);
          final bloc =
              context.read<BeautyClientPreferencesNotificationsBloc>();
          return Scaffold(
            body: SingleChildScrollView(
              padding: AppPaddings.allOffsetMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection(
                    child: ReminderNotificationsSectionMobile(
                      reminderEnabled: state.reminderEnabled,
                      reminderOneHourEnabled: state.reminderOneHourEnabled,
                      reminderMessageController: _reminderMessageController,
                      reminderMessageFocusNode: _reminderMessageFocusNode,
                      cancelNotificationEnabled: state.cancelNotificationEnabled,
                      cancelMessageController: _cancelMessageController,
                      cancelMessageFocusNode: _cancelMessageFocusNode,
                      vipBenefitsEnabled: state.vipBenefitsEnabled,
                      vipBenefitController: _vipBenefitController,
                      vipBenefitFocusNode: _vipBenefitFocusNode,
                      onReminderToggle: (val) => bloc.add(
                        BeautyToggleReminderEvent(isEnabled: val),
                      ),
                      onReminderOneHourToggle: (val) => bloc.add(
                        BeautyToggleReminderOneHourEvent(isEnabled: val),
                      ),
                      onReminderMessageChanged: (value) => bloc.add(
                        BeautyReminderMessageChanged(message: value),
                      ),
                      onCancelNotificationToggle: (val) => bloc.add(
                        BeautyToggleCancelNotificationEvent(isEnabled: val),
                      ),
                      onCancelMessageChanged: (value) => bloc.add(
                        BeautyCancelMessageChanged(message: value),
                      ),
                      onVipBenefitsToggle: (val) => bloc.add(
                        BeautyToggleVipBenefitsEvent(isEnabled: val),
                      ),
                      onVipBenefitsDescriptionChanged: (value) => bloc.add(
                        BeautyVipBenefitsDescriptionChanged(description: value),
                      ),
                    ),
                  ),
                  20.h.verticalSpace,
                  _buildSection(
                    child: AutoBlacklistSectionMobile(
                      autoBlacklistEnabled: state.autoBlacklistEnabled,
                      blockAfterCount: state.blockAfterCount,
                      blockOptions: _blockOptions,
                      autoBlockEnabled: state.autoBlockEnabled,
                      onAutoBlacklistToggle: (val) => bloc.add(
                        BeautyToggleAutoBlacklistEvent(isEnabled: val),
                      ),
                      onBlockAfterCountChanged: (val) => bloc.add(
                        BeautySetBlockAfterCountEvent(count: val),
                      ),
                      onAutoBlockToggle: (val) => bloc.add(
                        BeautyToggleAutoBlockEvent(isEnabled: val),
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

  Widget _buildSection({required Widget child}) {
    return SizedBox(
      width: double.infinity,
      child: child,
    );
  }

}


