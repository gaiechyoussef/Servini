import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class EditReservationFormTabletEst extends StatelessWidget {
  const EditReservationFormTabletEst({
    super.key,
    required this.editBloc,
    required this.onSelectDate,
    required this.onSelectTime,
    required this.onAddService,
    required this.onRemoveService,
    required this.onSave,
    required this.onCancel,
  });

  final EditReservationBloc editBloc;
  final VoidCallback onSelectDate;
  final void Function(bool isStart) onSelectTime;
  final VoidCallback onAddService;
  final void Function(int) onRemoveService;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              Localized.of(context).edit_reservation,
              style: Theme.of(context).textTheme.displayLarge,
            ),
            IconButton(
              onPressed: onCancel,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        24.h.verticalSpace,
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.nameController,
                        focusNode: editBloc.nameFocusNode,
                        hintText: Localized.of(context).client_name,
                        label: Localized.of(context).client_name,
                        keyboardType: TextInputType.text,
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.phoneController,
                        focusNode: editBloc.phoneFocusNode,
                        hintText: Localized.of(context).phone_number,
                        label: Localized.of(context).phone_number,
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                  ],
                ),
                16.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.dateController,
                        focusNode: editBloc.dateFocusNode,
                        hintText: Localized.of(context).date,
                        label: Localized.of(context).date,
                        readOnly: true,
                        onTap: onSelectDate,
                        keyboardType: TextInputType.datetime,
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.totalPriceController,
                        focusNode: editBloc.totalPriceFocusNode,
                        hintText: Localized.of(context).total,
                        label: Localized.of(context).total,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                16.h.verticalSpace,
                Text(
                  Localized.of(context).start_end_time,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                8.h.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.startTimeController,
                        focusNode: editBloc.startTimeFocusNode,
                        hintText: Localized.of(context).start_date,
                        label: '',
                        withLabel: false,
                        readOnly: true,
                        onTap: () => onSelectTime(true),
                        keyboardType: TextInputType.datetime,
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.endTimeController,
                        focusNode: editBloc.endTimeFocusNode,
                        hintText: Localized.of(context).end_date,
                        label: '',
                        withLabel: false,
                        readOnly: true,
                        onTap: () => onSelectTime(false),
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
                        controller: editBloc.avanceController,
                        focusNode: editBloc.avanceFocusNode,
                        hintText: Localized.of(context).avance,
                        label: Localized.of(context).avance,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    16.w.horizontalSpace,
                    Expanded(
                      child: InputTextField(
                        controller: editBloc.restController,
                        focusNode: editBloc.restFocusNode,
                        hintText: Localized.of(context).rest,
                        label: Localized.of(context).rest,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                16.h.verticalSpace,
                InputTextField(
                  controller: editBloc.specialRequestController,
                  focusNode: editBloc.specialRequestFocusNode,
                  hintText: Localized.of(context).special_request,
                  label: Localized.of(context).special_request,
                  keyboardType: TextInputType.text,
                  maxLines: 4,
                ),
                24.h.verticalSpace,
                SizedBox(
                  height: 40.h,
                  width: 165.w,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: onAddService,
                      icon: const Icon(Icons.add),
                      label: Text(
                        '${Localized.of(context).add} ${Localized.of(context).service}',
                      ),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        foregroundColor: AppColors.orangeFF4B26,
                        side: const BorderSide(
                          color: AppColors.orangeFF4B26,
                        ),
                      ),
                    ),
                  ),
                ),
                12.h.verticalSpace,
                LayoutBuilder(
                  builder: (context, constraints) {
                    final spacing = 16.w;
                    final runSpacing = 16.h;
                    final isWideLayout = constraints.maxWidth >= 600;
                    final cardWidth = isWideLayout
                        ? (constraints.maxWidth - spacing) / 2
                        : constraints.maxWidth;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: runSpacing,
                      children: List.generate(
                        editBloc.serviceEntries.length,
                        (index) => SizedBox(
                          width: cardWidth,
                          child: _buildServiceCard(context, index),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        24.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48.h,
                child: OutlinedButton(
                  onPressed: onCancel,
                  child: Text(Localized.of(context).cancel),
                ),
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              child: SizedBox(
                height: 48.h,
                child: ElevatedButton(
                  onPressed: onSave,
                  child: Text(Localized.of(context).save),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard(BuildContext context, int index) {
    final entry = editBloc.serviceEntries[index];
    return Container(
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.mediumBorderRadius,
        border: Border.all(color: AppColors.greyD0D0D0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${Localized.of(context).service} ${index + 1}',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: editBloc.serviceEntries.length > 1
                    ? () => onRemoveService(index)
                    : null,
              ),
            ],
          ),
          12.h.verticalSpace,
          InputTextField(
            controller: entry.serviceController,
            focusNode: entry.serviceFocusNode,
            hintText: Localized.of(context).service,
            label: Localized.of(context).service,
            keyboardType: TextInputType.text,
          ),
          12.h.verticalSpace,
          InputTextField(
            controller: entry.staffController,
            focusNode: entry.staffFocusNode,
            hintText: Localized.of(context).choose_staff,
            label: Localized.of(context).choose_staff,
            keyboardType: TextInputType.text,
          ),
        ],
      ),
    );
  }
}
