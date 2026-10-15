import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class TableCapacityZoneFields extends StatelessWidget {
  const TableCapacityZoneFields({
    super.key,
    required this.state,
    required this.bloc,
  });

  final TableCapacityState state;
  final TableCapacityBloc bloc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: state.zones.map((zone) {
        final controller = bloc.zoneControllers.putIfAbsent(
          zone.id,
          () => TextEditingController(text: zone.name),
        );
        final focusNode =
            bloc.zoneFocusNodes.putIfAbsent(zone.id, () => FocusNode());
        return Padding(
          padding: AppPaddings.allOffsetSmallPadding,
          child: InputTextField(
            controller: controller,
            focusNode: focusNode,
            hintText: Localized.of(context).add_zones,
            label: Localized.of(context).add_zones,
            withLabel: false,
            keyboardType: TextInputType.text,
            onChanged: (value) =>
                bloc.add(UpdateZoneNameEvent(zoneId: zone.id, name: value)),
            suffixIcon: const Icon(Icons.close),
            suffixIconOnTap: () => bloc.add(RemoveZoneEvent(zoneId: zone.id)),
          ),
        );
      }).toList(),
    );
  }
}

