import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/core/widgets/validations_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddSportBookFormTablet extends StatefulWidget {
  const AddSportBookFormTablet({
    super.key,
    required this.addBookBloc,
    required this.state,
    required this.paymentEntries,
  });

  final AddBookBloc addBookBloc;
  final AddBookState state;
  final List<MapEntry<SportPaymentMethod, String>> paymentEntries;

  @override
  State<AddSportBookFormTablet> createState() => _AddSportBookFormTabletState();
}

class _AddSportBookFormTabletState extends State<AddSportBookFormTablet> {
  static const List<String> _sports = [
    'Padel',
    'Tennis',
    'Golf',
    'Foot',
    'Bowling',
    'Volleyball',
  ];

  static const List<String> _terrains = ['Terrain A', 'Terrain B', 'Terrain C'];

  AddBookBloc get _addBookBloc => widget.addBookBloc;
  AddBookState get _state => widget.state;

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  void _pickDate() {
    CustomDatePickerDialog.show(
      context: context,
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 1),
      onDateSelected: (date) {
        final formattedDate = DateFormat('dd/MM/yyyy').format(date);
        _addBookBloc.add(DateChanged(formattedDate));
      },
    );
  }

  Future<void> _pickTime() async {
    final picked = await showTimePickerWidget(context);
    if (picked != null && mounted) {
      final formattedTime = _formatTimeOfDay(picked);
      _addBookBloc.add(TimeChanged(formattedTime));
    }
  }

  void _addParticipant() {
    final email = _addBookBloc.participantController.text.trim();
    final validationResult = validateEmail(context, email);
    if (validationResult != null) {
      _onParticipantEmailChanged(email);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(validationResult),
          backgroundColor: AppColors.redE66767,
        ),
      );
      return;
    }
    _addBookBloc.add(AddParticipant(email));
    _onParticipantEmailChanged('');
  }

  void _removeParticipant(String email) {
    _addBookBloc.add(RemoveParticipant(email));
  }

  String? _participantValidator(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return validateEmail(context, value.trim());
  }

  void _onParticipantEmailChanged(String value) {
    final email = value.trim();
    _addBookBloc.add(
      ParticipantEmailChanged(
        showValidation: email.isNotEmpty,
        hasAtSymbol: email.contains('@'),
        hasDot: email.contains('.'),
        isValidFormat: validateEmail(context, email) == null,
      ),
    );
  }

  String _formatAmount(double amount) => '${amount.toStringAsFixed(0)} DT';

  bool _shouldShowReferenceField(SportPaymentMethod paymentMethod) =>
      paymentMethod == SportPaymentMethod.transfer ||
      paymentMethod == SportPaymentMethod.cheque;

  @override
  Widget build(BuildContext context) {
    final totalAmount = _state.totalAmount;
    final advanceAmount = _state.advanceAmount;
    final restAmount = _state.restAmount;
    final paymentEntries = widget.paymentEntries;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: InputTextField(
                validator: (value) => validateName(context, value),
                controller: _addBookBloc.nameController,
                focusNode: _addBookBloc.nameFocusNode,
                hintText: Localized.of(context).client_name,
                label: Localized.of(context).client_name,
                keyboardType: TextInputType.text,
                onChanged: (value) => _addBookBloc.add(NameChanged(value)),
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: CountryPhoneInput(
                validator: (value) => validatePhoneNumber(value, '216'),
                phoneController: _addBookBloc.phoneController,
                phoneFocusNode: _addBookBloc.phoneFocusNode,
                label: Localized.of(context).phone_number,
                hintText: Localized.of(context).phone_number,
                onChanged: (value) => _addBookBloc.add(PhoneChanged(value)),
              ),
            ),
          ],
        ),
        24.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputDropdownField<String>(
                value: _state.selectedSport,
                label: Localized.of(context).sport_type,
                hintText: Localized.of(context).sport_type,
                decoration: InputDecoration(
                  labelText: Localized.of(context).sport_type,
                  border: const OutlineInputBorder(
                    borderRadius: AppBorderRadius.mediumBorderRadius,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                items: _sports
                    .map(
                      (sport) => DropdownMenuItem<String>(
                        value: sport,
                        child: Text(
                          sport,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    _addBookBloc.add(SportChanged(value));
                  }
                },
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: InputDropdownField<String>(
                value: _state.selectedTerrain,
                label: Localized.of(context).selected_terrain,
                hintText: Localized.of(context).selected_terrain,
                decoration: InputDecoration(
                  labelText: Localized.of(context).selected_terrain,
                  border: const OutlineInputBorder(
                    borderRadius: AppBorderRadius.mediumBorderRadius,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                items: _terrains
                    .map(
                      (terrain) => DropdownMenuItem<String>(
                        value: terrain,
                        child: Text(
                          terrain,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    _addBookBloc.add(TerrainChanged(value));
                  }
                },
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: _addBookBloc.dateController,
                focusNode: _addBookBloc.dateFocusNode,
                hintText: Localized.of(context).pick_date,
                label: Localized.of(context).pick_date,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.calendarIcon),
                onTap: _pickDate,
                keyboardType: TextInputType.datetime,
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: _addBookBloc.timeController,
                focusNode: _addBookBloc.timeFocusNode,
                hintText: Localized.of(context).pick_time,
                label: Localized.of(context).pick_time,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                onTap: _pickTime,
                keyboardType: TextInputType.datetime,
              ),
            ),
          ],
        ),
        24.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(Localized.of(context).add_coach),
                  ),
                  12.w.horizontalSpace,
                  AppSwitchWidget(
                    isActive: _state.withCoach,
                    switchValueUpdated: (val) =>
                        _addBookBloc.add(WithCoachToggled(val)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(Localized.of(context).equipment_included),
                  ),
                  12.w.horizontalSpace,
                  AppSwitchWidget(
                    isActive: _state.equipmentIncluded,
                    switchValueUpdated: (val) =>
                        _addBookBloc.add(EquipmentIncludedToggled(val)),
                  ),
                ],
              ),
            ),
          ],
        ),
        24.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: _addBookBloc.participantController,
                focusNode: _addBookBloc.participantFocusNode,
                hintText: Localized.of(context).enter_email,
                label: Localized.of(context).participants,
                onChanged: _onParticipantEmailChanged,
                validator: _participantValidator,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _addParticipant,
                ),
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            12.w.horizontalSpace,
            Row(
              children: [
                Checkbox(
                  value: _state.markAsGuest,
                  onChanged: (val) =>
                      _addBookBloc.add(MarkAsGuestToggled(val ?? true)),
                ),
                Text(
                  Localized.of(context).mark_as_guest,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        if (_state.showParticipantValidation &&
            _addBookBloc.participantController.text.isNotEmpty &&
            !_state.participantIsValidFormat) ...[
          8.h.verticalSpace,
          EmailValidationWidget(
            hasAtSymbol: _state.participantHasAtSymbol,
            hasDot: _state.participantHasDot,
            isValidFormat: _state.participantIsValidFormat,
          ),
        ],
        if (_state.participants.isNotEmpty) ...[
          8.h.verticalSpace,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: _state.participants
                .map(
                  (email) => Chip(
                    label: Text(
                      email,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    onDeleted: () => _removeParticipant(email),
                  ),
                )
                .toList(),
          ),
        ],
        20.h.verticalSpace,
        Text(
          Localized.of(context).payment_information,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        16.h.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(
                  Localized.of(context).total,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  _formatAmount(totalAmount),
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            40.w.horizontalSpace,
            Column(
              children: [
                Text(
                  Localized.of(context).avance,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  _formatAmount(advanceAmount),
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            40.w.horizontalSpace,
            Column(
              children: [
                Text(
                  Localized.of(context).rest,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  _formatAmount(restAmount),
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
          ],
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).pay_advance_with,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            ...paymentEntries.map((entry) {
              final isSelected = _state.paymentMethod == entry.key;
              final isLast = entry.key == paymentEntries.last.key;
              return Padding(
                padding: EdgeInsets.only(right: isLast ? 0 : 20.w),
                child: _RadioOptionWidget(
                  option: entry.value,
                  initiallySelected: isSelected,
                  onChanged: (selected) {
                    if (selected) {
                      _addBookBloc.add(PaymentMethodChanged(entry.key));
                    }
                  },
                ),
              );
            }),
            const Spacer(),
          ],
        ),
        if (_shouldShowReferenceField(_state.paymentMethod)) ...[
          16.h.verticalSpace,
          SizedBox(
            width: 300.w,
            child: InputTextField(
              controller: _addBookBloc.referenceController,
              focusNode: _addBookBloc.referenceFocusNode,
              hintText: 'Enter Réf chèque / virement bancaire',
              label: 'Enter Réf chèque / virement bancaire',
              keyboardType: TextInputType.text,
              onChanged: (value) => _addBookBloc.add(ReferenceChanged(value)),
            ),
          ),
        ],
        26.h.verticalSpace,
      ],
    );
  }
}

class _RadioOptionWidget extends StatefulWidget {
  const _RadioOptionWidget({
    required this.option,
    this.initiallySelected = false,
    this.onChanged,
  });

  final String option;
  final bool initiallySelected;
  final ValueChanged<bool>? onChanged;

  @override
  State<_RadioOptionWidget> createState() => _RadioOptionWidgetState();
}

class _RadioOptionWidgetState extends State<_RadioOptionWidget> {
  late bool _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initiallySelected;
  }

  @override
  void didUpdateWidget(covariant _RadioOptionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initiallySelected != widget.initiallySelected) {
      setState(() {
        _selected = widget.initiallySelected;
      });
    }
  }

  void _toggle() {
    if (_selected) return;
    setState(() {
      _selected = true;
    });
    widget.onChanged?.call(true);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _selected ? AppColors.green0B8A00 : AppColors.greyD0D0D0,
                width: 2,
              ),
            ),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: _selected ? 10 : 0,
                height: _selected ? 10 : 0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.green0B8A00,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(widget.option, style: Theme.of(context).textTheme.displayMedium),
        ],
      ),
    );
  }
}
