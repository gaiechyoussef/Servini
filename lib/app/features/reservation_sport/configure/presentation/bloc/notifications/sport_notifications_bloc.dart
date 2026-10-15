import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'sport_notifications_event.dart';
import 'sport_notifications_state.dart';

class SportNotificationsBloc
    extends Bloc<SportNotificationsEvent, SportNotificationsState> {
  final TextEditingController confirmationController = TextEditingController();
  final FocusNode confirmationFocusNode = FocusNode();

  final TextEditingController reminder24Controller = TextEditingController();
  final FocusNode reminder24FocusNode = FocusNode();

  final TextEditingController reminder1hController = TextEditingController();
  final FocusNode reminder1hFocusNode = FocusNode();

  final TextEditingController cancelController = TextEditingController();
  final FocusNode cancelFocusNode = FocusNode();

  SportNotificationsBloc() : super(SportNotificationsState.initial()) {
    on<SportNotificationToggled>(_onNotificationToggled);
    on<SportNotificationChannelToggled>(_onChannelToggled);
    on<SportNotificationMessageChanged>(_onMessageChanged);
  }

  void _onNotificationToggled(
    SportNotificationToggled event,
    Emitter<SportNotificationsState> emit,
  ) {
    emit(_updateState(
      state,
      event.type,
      (setting) => setting.copyWith(enabled: event.isEnabled),
    ));
  }

  void _onChannelToggled(
    SportNotificationChannelToggled event,
    Emitter<SportNotificationsState> emit,
  ) {
    emit(_updateState(
      state,
      event.type,
      (setting) {
        final updatedChannels = Set<SportNotificationChannel>.from(
          setting.channels,
        );
        if (event.isSelected) {
          updatedChannels.add(event.channel);
        } else {
          updatedChannels.remove(event.channel);
        }
        return setting.copyWith(channels: updatedChannels);
      },
    ));
  }

  void _onMessageChanged(
    SportNotificationMessageChanged event,
    Emitter<SportNotificationsState> emit,
  ) {
    emit(_updateState(
      state,
      event.type,
      (setting) => setting.copyWith(message: event.message),
    ));
  }

  SportNotificationsState _updateState(
    SportNotificationsState current,
    SportNotificationType type,
    SportNotificationSetting Function(SportNotificationSetting setting) updater,
  ) {
    switch (type) {
      case SportNotificationType.confirmation:
        return current.copyWith(confirmation: updater(current.confirmation));
      case SportNotificationType.reminder24h:
        return current.copyWith(reminder24h: updater(current.reminder24h));
      case SportNotificationType.reminder1h:
        return current.copyWith(reminder1h: updater(current.reminder1h));
      case SportNotificationType.cancellation:
        return current.copyWith(cancellation: updater(current.cancellation));
    }
  }

  @override
  Future<void> close() {
    confirmationController.dispose();
    confirmationFocusNode.dispose();
    reminder24Controller.dispose();
    reminder24FocusNode.dispose();
    reminder1hController.dispose();
    reminder1hFocusNode.dispose();
    cancelController.dispose();
    cancelFocusNode.dispose();
    return super.close();
  }
}
