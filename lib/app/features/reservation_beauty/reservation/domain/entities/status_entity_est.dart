import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

enum ReservationStatus {
  acceptedPaid,
  pending,
  awaitingPayment,
  waitList,
  checkedIn,
  full,
  refused,
  cancelled,
  noShow;

  String getStatusText() {
    switch (this) {
      case ReservationStatus.acceptedPaid:
        return Localized.current.accepted_paid;
      case ReservationStatus.pending:
        return Localized.current.pending;
      case ReservationStatus.awaitingPayment:
        return Localized.current.awaiting_payment;
      case ReservationStatus.waitList:
        return Localized.current.wait_list;
      case ReservationStatus.full:
        return Localized.current.full;
      case ReservationStatus.checkedIn:
        return Localized.current.checked_in;
      case ReservationStatus.refused:
        return Localized.current.refused;
      case ReservationStatus.cancelled:
        return Localized.current.cancelled;
      case ReservationStatus.noShow:
        return Localized.current.no_show;
    }
  }

  Color getStatusColor() {
    switch (this) {
      case ReservationStatus.acceptedPaid:
        return AppColors.green5ADE4A;
      case ReservationStatus.pending:
        return AppColors.orangeE59E03;
      case ReservationStatus.awaitingPayment:
        return AppColors.orangeFF4B26;
      case ReservationStatus.waitList:
        return AppColors.orangeFF9800;
      case ReservationStatus.full:
        return AppColors.purple6F42C1;
      case ReservationStatus.checkedIn:
        return AppColors.blue007BFF;
      case ReservationStatus.refused:
        return AppColors.redD32F2F;
      case ReservationStatus.cancelled:
        return AppColors.grey616161;
      case ReservationStatus.noShow:
        return AppColors.grey616161;
    }
  }

  String _getStatusIconPath() {
    switch (this) {
      case ReservationStatus.acceptedPaid:
        return AppImages.acceptIconPath;
      case ReservationStatus.pending:
        return AppImages.pendingIconPath;
      case ReservationStatus.awaitingPayment:
        return AppImages.awaitingIconPath;
      case ReservationStatus.waitList:
        return AppImages.waitListIconPath;
      case ReservationStatus.checkedIn:
        return AppImages.checkedInIconPath;
      case ReservationStatus.full:
        return AppImages.fullIconPath;
      case ReservationStatus.refused:
        return AppImages.refusedIconPath;
      case ReservationStatus.cancelled:
        return AppImages.cancelledIconPath;
      case ReservationStatus.noShow:
        return AppImages.noShowIconPath;
    }
  }

  SvgPicture getStatusIcon() {
    return SvgPicture.asset(_getStatusIconPath());
  }

  SvgPicture getStatusIconCard() {
    return SvgPicture.asset(
      _getStatusIconPath(),
      // ignore: deprecated_member_use
      color: getStatusColor(),
    );
  }

  SvgPicture getStatusIconBlack() {
    return SvgPicture.asset(
      _getStatusIconPath(),
      // ignore: deprecated_member_use
      color: AppColors.black080D1C,
    );
  }
}
