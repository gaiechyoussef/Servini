import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationFormMobile extends StatelessWidget {
  final ReservationEditBloc editBloc;
  final VoidCallback onStartAddParticipant;
  final VoidCallback onConfirmAddParticipant;
  final VoidCallback onCancelAddParticipant;
  final void Function(String) onRemoveParticipant;

  const EditReservationFormMobile({
    super.key,
    required this.editBloc,
    required this.onStartAddParticipant,
    required this.onConfirmAddParticipant,
    required this.onCancelAddParticipant,
    required this.onRemoveParticipant,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = editBloc;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputTextField(
          controller: bloc.nameController,
          label: Localized.of(context).client_name,
          focusNode: bloc.nameFocusNode,
          hintText: emptyString,
          keyboardType: TextInputType.text,
          onChanged: (value) => bloc.add(NameChanged(name: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.phoneController,
          label: Localized.of(context).phone_number,
          hintText: '',
          keyboardType: TextInputType.phone,
          focusNode: bloc.phoneFocusNode,
          onChanged: (value) => bloc.add(PhoneChanged(phone: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.consumerProfileController,
          label: Localized.of(context).consumer_profile,
          hintText: '',
          focusNode: bloc.consumerProfileFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) =>
              bloc.add(ConsumerProfileChanged(consumerProfile: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.areaController,
          label: Localized.of(context).area,
          hintText: '',
          focusNode: bloc.areaFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) => bloc.add(AreaChanged(area: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.tableNumberController,
          label: Localized.of(context).table_number,
          hintText: '',
          focusNode: bloc.tableNumberFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) =>
              bloc.add(TableNumberChanged(tableNumber: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.occasionController,
          label: Localized.of(context).occasion,
          hintText: '',
          focusNode: bloc.occasionFocusNode,
          keyboardType: TextInputType.text,
          onChanged: (value) => bloc.add(OccasionChanged(occasion: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.numberOfGuestsController,
          label: Localized.of(context).number_of_guests,
          hintText: '',
          focusNode: bloc.numberOfGuestsFocusNode,
          keyboardType: TextInputType.number,
          onChanged: (value) =>
              bloc.add(NumberOfGuestsChanged(numberOfGuests: value)),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.specialRequestController,
          label: Localized.of(context).special_request,
          hintText: '',
          focusNode: bloc.specialRequestFocusNode,
          keyboardType: TextInputType.text,
          maxLines: 3,
          onChanged: (value) =>
              bloc.add(SpecialRequestChanged(specialRequest: value)),
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).participants,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        12.h.verticalSpace,
        BlocBuilder<ReservationEditBloc, ReservationEditState>(
          bloc: bloc,
          builder: (context, state) {
            final participants = state is ReservationEditReady
                ? state.participants
                : const <String>[];
            final isAddingParticipant = state is ReservationEditReady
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
                ParticipantsListMobile(
                  participants: participants,
                  isAddingParticipant: isAddingParticipant,
                  onStartAddParticipant: onStartAddParticipant,
                  onRemoveParticipant: onRemoveParticipant,
                ),
                if (isAddingParticipant &&
                    bloc.newParticipantController != null &&
                    bloc.newParticipantFocusNode != null) ...[
                  16.h.verticalSpace,
                  AddParticipantRowMobile(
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
