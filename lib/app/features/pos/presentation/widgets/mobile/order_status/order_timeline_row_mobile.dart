import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/app/features/pos/presentation/helpers/order_timeline_helper.dart';
import 'package:srp/config/colors/app_colors.dart';

class OrderTimelineRowMobile extends StatefulWidget {
  final Order order;
  final UIOrderStatus? status;
  final Color cardTextColor;

  const OrderTimelineRowMobile({
    super.key,
    required this.order,
    this.status,
    required this.cardTextColor,
  });

  @override
  State<OrderTimelineRowMobile> createState() => _OrderTimelineRowMobileState();
}

class _OrderTimelineRowMobileState extends State<OrderTimelineRowMobile> {
  bool _isHidden = false;
  final DateFormat _timeFormatter = DateFormat('HH:mm');

  @override
  Widget build(BuildContext context) {
    final stages = OrderTimelineHelper.buildTimelineStages(
      widget.order,
      widget.status,
    );
    if (stages.isEmpty) return const SizedBox.shrink();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: _isHidden ? 0.0 : 1.0,
            child: Visibility(
              visible: !_isHidden,
              maintainState: true,
              maintainAnimation: true,
              maintainSize: true,
              child: Wrap(
                spacing: 4.w,
                runSpacing: 8.h,
                children: stages
                    .map(
                      (stage) => _TimelineChipWidget(
                        stage: stage,
                        status: widget.status,
                        timeFormatter: _timeFormatter,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
        _TimelineToggleWidget(
          isHidden: _isHidden,
          onToggle: () {
            setState(() {
              _isHidden = !_isHidden;
            });
          },
        ),
      ],
    );
  }
}

class _TimelineChipWidget extends StatelessWidget {
  final TimelineStage stage;
  final UIOrderStatus? status;
  final DateFormat timeFormatter;

  const _TimelineChipWidget({
    required this.stage,
    this.status,
    required this.timeFormatter,
  });

  @override
  Widget build(BuildContext context) {
    final chipBackground = status == UIOrderStatus.accepted
        ? stage.color.withValues(alpha: 0.15)
        : stage.color.withValues(alpha: 0.25);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: 1,
      child: Tooltip(
        message: '${stage.staffName} • ${timeFormatter.format(stage.time)}',
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: chipBackground,
            borderRadius: BorderRadius.circular(6.r),
            border: Border.all(
              color: stage.color,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 9.r,
                backgroundColor: stage.color.withValues(alpha: 0.25),
                backgroundImage: stage.staffAvatarUrl.isNotEmpty
                    ? NetworkImage(stage.staffAvatarUrl)
                    : null,
              ),
              SizedBox(width: 6.w),
              Icon(
                stage.icon,
                color: stage.color,
                size: 14.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                timeFormatter.format(stage.time),
                style: TextStyle(
                  color: stage.color,
                  fontWeight: FontWeight.w600,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineToggleWidget extends StatelessWidget {
  final bool isHidden;
  final VoidCallback onToggle;

  const _TimelineToggleWidget({
    required this.isHidden,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: AppColors.black0E0E0E.withValues(alpha: 0.85),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.whiteColor.withValues(alpha: 0.6),
            width: 1,
          ),
        ),
        child: Icon(
          isHidden ? Icons.visibility : Icons.visibility_off,
          size: 14.sp,
          color: AppColors.whiteColor,
        ),
      ),
    );
  }
}

