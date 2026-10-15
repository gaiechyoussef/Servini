import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TimeSchedulingAreasSection extends StatelessWidget {
  const TimeSchedulingAreasSection({
    super.key,
    required this.state,
    required this.bloc,
  });

  final TimeSchedulingRulesState state;
  final TimeSchedulingRulesBloc bloc;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                Localized.of(context).add_area,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            GestureDetector(
              onTap: () => bloc.add(AddReservationAreaEvent()),
              child: Container(
                padding: AppPaddings.allOffsetMediumPadding,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.greyD0D0D0),
                  borderRadius: AppBorderRadius.mediumBorderRadius,
                ),
                child: Text(
                  Localized.of(context).add,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ),
          ],
        ),
        ...state.areas.map((entry) {
          final controller = bloc.areaControllers.putIfAbsent(
            entry.id,
            () => TextEditingController(text: entry.value),
          );
          final focusNode =
              bloc.areaFocusNodes.putIfAbsent(entry.id, () => FocusNode());
          return Padding(
            padding: AppPaddings.allOffsetSmallPadding,
            child: InputTextField(
              controller: controller,
              focusNode: focusNode,
              hintText: Localized.of(context).add_area,
              label: Localized.of(context).add_area,
              withLabel: false,
              keyboardType: TextInputType.text,
              onChanged: (value) => bloc.add(
                UpdateReservationAreaEvent(entryId: entry.id, value: value),
              ),
              suffixIcon: const Icon(Icons.close),
              suffixIconOnTap: () =>
                  bloc.add(RemoveReservationAreaEvent(entryId: entry.id)),
            ),
          );
        }),
      ],
    );
  }
}
