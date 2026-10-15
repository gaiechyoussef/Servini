import 'package:srp/generated/l10n.dart';

enum PaymentMethodEnum {
  cash,
  card,
  online_payment,
  gift_card,
  other,
}

extension PaymentMethodExtension on PaymentMethodEnum {
  String get text {
    switch (this) {
      case PaymentMethodEnum.cash:
        return Localized.current.cash;
      case PaymentMethodEnum.card:
        return Localized.current.credit_card_tpe;
      case PaymentMethodEnum.online_payment:
        return Localized.current.online_payment;
      case PaymentMethodEnum.gift_card:
        return Localized.current.restaurant_tickets;
      case PaymentMethodEnum.other:
        return Localized.current.other;
    }
  }
}
