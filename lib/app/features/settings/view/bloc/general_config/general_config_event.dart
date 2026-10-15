import 'package:srp/app/features/settings/domain/entities/payment_method_entity.dart';

abstract class GeneralConfigEvent {}

class LoadPaymentMethods extends GeneralConfigEvent {}

class TogglePaymentMethod extends GeneralConfigEvent {
  final int index;
  final bool isActive;

  TogglePaymentMethod({required this.index, required this.isActive});
}

class SavePaymentMethodDirectly extends GeneralConfigEvent {
  final String name;
  final String icon;
  final bool isActive;

  SavePaymentMethodDirectly({
    required this.name,
    required this.icon,
    required this.isActive,
  });
}

class AddPaymentMethod extends GeneralConfigEvent {
  final String name;
  final String icon;
  final bool isActive;
  final bool isPending;
  final String id;

  AddPaymentMethod({
    required this.name,
    required this.icon,
    required this.isActive,
    this.isPending = true,
    required this.id,
  });
}

class UpdatePaymentMethod extends GeneralConfigEvent {
  final int index;
  final String name;
  final String icon;
  final bool isActive;
  final String id;

  UpdatePaymentMethod({
    required this.index,
    required this.name,
    required this.icon,
    required this.isActive,
    required this.id,
  });
}

class SaveGeneralConfig extends GeneralConfigEvent {}

class LoadCurrencies extends GeneralConfigEvent {}

class ChangePrincipalCurrency extends GeneralConfigEvent {
  final String currency;

  ChangePrincipalCurrency({required this.currency});
}

class ToggleSecondaryCurrency extends GeneralConfigEvent {
  final bool showSecondary;

  ToggleSecondaryCurrency({required this.showSecondary});
}

class ChangeRateType extends GeneralConfigEvent {
  final bool isManual;

  ChangeRateType({required this.isManual});
}

class ToggleCurrency extends GeneralConfigEvent {
  final int index;
  final bool isActive;

  ToggleCurrency({required this.index, required this.isActive});
}

class AddCurrency extends GeneralConfigEvent {
  final String code;
  final String rate;
  final String name;
  final bool isActive;

  AddCurrency({
    required this.code,
    required this.rate,
    required this.name,
    required this.isActive,
  });
}

class UpdateCurrency extends GeneralConfigEvent {
  final int index;
  final String code;
  final String rate;
  final String name;
  final bool isActive;

  UpdateCurrency({
    required this.index,
    required this.code,
    required this.rate,
    required this.name,
    required this.isActive,
  });
}

class LoadTaxes extends GeneralConfigEvent {}

class ToggleTax extends GeneralConfigEvent {
  final int index;
  final bool isActive;

  ToggleTax({required this.index, required this.isActive});
}

class StartAddingPaymentMethod extends GeneralConfigEvent {}

class CancelAddingPaymentMethod extends GeneralConfigEvent {}

class StartEditingPaymentMethod extends GeneralConfigEvent {
  final int index;
  final PaymentMethodEntity paymentMethod;
  StartEditingPaymentMethod({
    required this.index,
    required this.paymentMethod,
  });
}

class CancelEditingPaymentMethod extends GeneralConfigEvent {}

class ToggleNewPaymentMethodActive extends GeneralConfigEvent {
  final bool isActive;
  ToggleNewPaymentMethodActive({
    required this.isActive,
  });
}

class ToggleEditPaymentMethodActive extends GeneralConfigEvent {
  final bool isActive;
  ToggleEditPaymentMethodActive({
    required this.isActive,
  });
}
