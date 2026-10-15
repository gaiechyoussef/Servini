import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

enum ReservationStatus {
  acceptedPaid,

  awaitingPayment,

 
  cancelled,
  noShow;

  String getStatusText() {
    switch (this) {
      case ReservationStatus.acceptedPaid:
        return Localized.current.accepted_paid;
    
      case ReservationStatus.awaitingPayment:
        return Localized.current.awaiting_payment;
     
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
     
      case ReservationStatus.awaitingPayment:
        return AppColors.orangeFF4B26;
    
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
   
      case ReservationStatus.awaitingPayment:
        return AppImages.awaitingIconPath;
    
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

