import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class AddParticipantRowTablet extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const AddParticipantRowTablet({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InputTextField(
            controller: controller,
            label: Localized.of(context).participant_name,
            hintText: Localized.of(context).enter_participant_name,
            keyboardType: TextInputType.text,
            focusNode: focusNode,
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






