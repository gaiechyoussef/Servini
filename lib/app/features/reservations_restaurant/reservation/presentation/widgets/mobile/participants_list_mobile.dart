import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class ParticipantsListMobile extends StatelessWidget {
  final List<String> participants;
  final bool isAddingParticipant;
  final VoidCallback onStartAddParticipant;
  final void Function(String) onRemoveParticipant;

  const ParticipantsListMobile({
    super.key,
    required this.participants,
    required this.isAddingParticipant,
    required this.onStartAddParticipant,
    required this.onRemoveParticipant,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        ...participants.map(
          (participant) => Chip(
            backgroundColor: AppColors.greyDBDEE1,
            label: Text(
              participant,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onDeleted: () => onRemoveParticipant(participant),
            deleteIcon: const Icon(Icons.close, size: 18),
          ),
        ),
        if (!isAddingParticipant)
          ActionChip(
            label: const Icon(Icons.add, size: 16),
            onPressed: onStartAddParticipant,
            backgroundColor: AppColors.greyDBDEE1,
          ),
      ],
    );
  }
}

