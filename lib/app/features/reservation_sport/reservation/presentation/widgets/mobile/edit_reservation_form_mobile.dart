import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationFormMobileSport extends StatelessWidget {
  final SportReservationEditBloc editBloc;
  final VoidCallback onStartAddParticipant;
  final VoidCallback onConfirmAddParticipant;
  final VoidCallback onCancelAddParticipant;
  final void Function(String) onRemoveParticipant;

  const EditReservationFormMobileSport({
    super.key,
    required this.editBloc,
    required this.onStartAddParticipant,
    required this.onConfirmAddParticipant,
    required this.onCancelAddParticipant,
    required this.onRemoveParticipant,
  });

  void _pickDate(BuildContext context) {
    CustomDatePickerDialog.show(
      context: context,
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 1),
      onDateSelected: (date) => editBloc.add(SportDateChanged(date)),
    );
  }

  Future<void> _pickStartTime(BuildContext context) async {
    final picked = await showTimePickerWidget(context);
    if (picked != null) {
      editBloc.add(SportStartTimeChanged(picked));
    }
  }

  Future<void> _pickEndTime(BuildContext context) async {
    final picked = await showTimePickerWidget(context);
    if (picked != null) {
      editBloc.add(SportEndTimeChanged(picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = editBloc;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputTextField(
          controller: bloc.nameController,
          label: Localized.of(context).client_name,
          hintText: Localized.of(context).client_name,
          focusNode: bloc.nameFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) => bloc.add(SportNameChanged(name: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.phoneController,
          label: Localized.of(context).phone_number,
          hintText: Localized.of(context).phone_number,
          focusNode: bloc.phoneFocusNode,
          keyboardType: TextInputType.phone,
          onChanged: (value) => bloc.add(SportPhoneChanged(phone: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.terrainController,
          label: Localized.of(context).selected_terrain,
          hintText: Localized.of(context).selected_terrain,
          focusNode: bloc.terrainFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) => bloc.add(SportTerrainChanged(terrain: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.dateController,
          focusNode: bloc.dateFocusNode,
          hintText: Localized.of(context).pick_date,
          label: Localized.of(context).pick_date,
          readOnly: true,
          suffixIcon: const ThemedSvg(AppImages.calendarIcon),
          onTap: () => _pickDate(context),
          keyboardType: TextInputType.datetime,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: bloc.startTimeController,
                focusNode: bloc.startTimeFocusNode,
                hintText: Localized.of(context).pick_time,
                label: Localized.of(context).pick_time,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                onTap: () => _pickStartTime(context),
                keyboardType: TextInputType.datetime,
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: bloc.endTimeController,
                focusNode: bloc.endTimeFocusNode,
                hintText: Localized.of(context).pick_time,
                label: Localized.of(context).pick_time,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                onTap: () => _pickEndTime(context),
                keyboardType: TextInputType.datetime,
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: bloc.participantsCountController,
                focusNode: bloc.participantsCountFocusNode,
                hintText: Localized.of(context).participants,
                label: Localized.of(context).participants,
                keyboardType: TextInputType.number,
                onChanged: (value) => bloc
                    .add(SportParticipantsCountChanged(participantsCount: value)),
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: bloc.paidController,
                focusNode: bloc.paidFocusNode,
                hintText: Localized.of(context).paid,
                label: Localized.of(context).paid,
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    bloc.add(SportPaidChanged(paid: value)),
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: bloc.totalController,
                focusNode: bloc.totalFocusNode,
                hintText: Localized.of(context).total,
                label: Localized.of(context).total,
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    bloc.add(SportTotalChanged(total: value)),
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: bloc.advanceController,
                focusNode: bloc.advanceFocusNode,
                hintText: Localized.of(context).avance,
                label: Localized.of(context).avance,
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    bloc.add(SportAdvanceChanged(advance: value)),
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.restController,
          focusNode: bloc.restFocusNode,
          hintText: Localized.of(context).rest,
          label: Localized.of(context).rest,
          keyboardType: TextInputType.number,
          readOnly: true,
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).participants,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        12.h.verticalSpace,
        BlocBuilder<SportReservationEditBloc, SportReservationEditState>(
          bloc: bloc,
          builder: (context, state) {
            final participants = state is SportReservationEditReady
                ? state.participants
                : const <String>[];
            final isAddingParticipant = state is SportReservationEditReady
                ? state.isAddingParticipant
                : false;

            if (isAddingParticipant && bloc.newParticipantFocusNode != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                bloc.newParticipantFocusNode?.requestFocus();
              });
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ParticipantsChips(
                  participants: participants,
                  isAddingParticipant: isAddingParticipant,
                  onStartAddParticipant: onStartAddParticipant,
                  onRemoveParticipant: onRemoveParticipant,
                ),
                if (isAddingParticipant &&
                    bloc.newParticipantController != null &&
                    bloc.newParticipantFocusNode != null) ...[
                  16.h.verticalSpace,
                  _AddParticipantRow(
                    controller: bloc.newParticipantController!,
                    focusNode: bloc.newParticipantFocusNode!,
                    onConfirm: onConfirmAddParticipant,
                    onCancel: onCancelAddParticipant,
                  ),
                ],
              ],
            );
          },
        ),
        24.h.verticalSpace,
      ],
    );
  }
}

class _ParticipantsChips extends StatelessWidget {
  const _ParticipantsChips({
    required this.participants,
    required this.isAddingParticipant,
    required this.onStartAddParticipant,
    required this.onRemoveParticipant,
  });

  final List<String> participants;
  final bool isAddingParticipant;
  final VoidCallback onStartAddParticipant;
  final void Function(String) onRemoveParticipant;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        ...participants.map(
          (participant) => Chip(
            label: Text(
              participant,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onDeleted: () => onRemoveParticipant(participant),
          ),
        ),
        if (!isAddingParticipant)
          ActionChip(
            label: const Icon(Icons.add, size: 16),
            onPressed: onStartAddParticipant,
          ),
      ],
    );
  }
}

class _AddParticipantRow extends StatelessWidget {
  const _AddParticipantRow({
    required this.controller,
    required this.focusNode,
    required this.onConfirm,
    required this.onCancel,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InputTextField(
            controller: controller,
            focusNode: focusNode,
            label: Localized.of(context).participant_name,
            hintText: Localized.of(context).enter_participant_name,
            keyboardType: TextInputType.text,
          ),
        ),
        8.w.horizontalSpace,
        IconButton(
          icon: const Icon(Icons.check, color: Colors.green),
          onPressed: onConfirm,
        ),
        IconButton(
          icon: const Icon(Icons.close, color: Colors.red),
          onPressed: onCancel,
        ),
      ],
    );
  }
}

