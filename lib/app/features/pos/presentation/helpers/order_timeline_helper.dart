import 'package:flutter/material.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_status_mapper.dart';
import 'package:srp/config/colors/app_colors.dart';

/// Represents a stage in the order timeline
class TimelineStage {
  final String id;
  final Color color;
  final IconData icon;
  final DateTime time;
  final String staffName;
  final String staffAvatarUrl;

  TimelineStage({
    required this.id,
    required this.color,
    required this.icon,
    required this.time,
    required this.staffName,
    required this.staffAvatarUrl,
  });
}

/// Helper class for building order timeline stages
class OrderTimelineHelper {
  static const _staffDirectory = [
    _StaffMember(name: 'Ahmad', avatarUrl: 'https://i.pravatar.cc/150?img=1'),
    _StaffMember(name: 'Salma', avatarUrl: 'https://i.pravatar.cc/150?img=5'),
    _StaffMember(name: 'Ameni', avatarUrl: 'https://i.pravatar.cc/150?img=12'),
    _StaffMember(
        name: 'Youssef', avatarUrl: 'https://i.pravatar.cc/150?img=21'),
  ];

  /// Build timeline stages for an order based on its status
  static List<TimelineStage> buildTimelineStages(
    Order order,
    UIOrderStatus? status,
  ) {
    if (status == null) return [];

    final stages = <TimelineStage>[];
    final base = order.createdAt;

    void addStage(
      String id,
      Color color,
      IconData icon,
      int offsetMinutes,
    ) {
      final staff = _resolveStaffForStage(order.id, id);
      stages.add(
        TimelineStage(
          id: id,
          color: color,
          icon: icon,
          time: base.add(Duration(minutes: offsetMinutes)),
          staffName: staff.name,
          staffAvatarUrl: staff.avatarUrl,
        ),
      );
    }

    addStage(
      'created',
      AppColors.blue0066FF,
      Icons.radio_button_checked,
      0,
    );

    if (status == UIOrderStatus.newOrders) {
      return stages;
    }

    addStage(
      'accepted',
      AppColors.blue0066FF.withValues(alpha: 0.85),
      Icons.task_alt,
      5,
    );

    if (status == UIOrderStatus.accepted) {
      return stages;
    }

    addStage(
      'preparing',
      AppColors.orangeFF9800,
      Icons.local_dining,
      12,
    );

    if (status == UIOrderStatus.beingPrepared) {
      return stages;
    }

    addStage(
      'ready',
      AppColors.orangeFF4500,
      Icons.outdoor_grill,
      18,
    );

    if (status == UIOrderStatus.ready) {
      return stages;
    }

    if (status == UIOrderStatus.paid) {
      addStage(
        'paid',
        AppColors.green3E9353,
        Icons.payments,
        25,
      );
    }

    if (status == UIOrderStatus.canceled) {
      final staff = _resolveStaffForStage(order.id, 'canceled');
      stages
        ..removeWhere((stage) => stage.id == 'ready')
        ..add(
          TimelineStage(
            id: 'canceled',
            color: AppColors.redB7001A,
            icon: Icons.cancel,
            time: base.add(const Duration(minutes: 20)),
            staffName: staff.name,
            staffAvatarUrl: staff.avatarUrl,
          ),
        );
    }

    return stages;
  }

  static _StaffMember _resolveStaffForStage(String orderId, String stageId) {
    if (_staffDirectory.isEmpty) {
      return const _StaffMember(name: 'Staff', avatarUrl: '');
    }

    final index = ('$orderId-$stageId').hashCode.abs() % _staffDirectory.length;
    return _staffDirectory[index];
  }
}

class _StaffMember {
  final String name;
  final String avatarUrl;

  const _StaffMember({
    required this.name,
    required this.avatarUrl,
  });
}
