import 'package:equatable/equatable.dart';
import 'package:srp/app/features/settings/domain/entities/payment_method_entity.dart';
import 'package:srp/app/features/settings/domain/entities/currency_entity.dart';
import 'package:srp/app/features/settings/domain/entities/tax_entity.dart';

class GeneralConfigEntity extends Equatable {
  final List<PaymentMethodEntity> paymentMethods;
  final List<CurrencyEntity> currencies;
  final List<TaxEntity> taxes;
  final String selectedPrincipalCurrency;
  final bool showSecondaryCurrency;
  final bool isManualRate;

  const GeneralConfigEntity({
    required this.paymentMethods,
    required this.currencies,
    required this.taxes,
    required this.selectedPrincipalCurrency,
    required this.showSecondaryCurrency,
    required this.isManualRate,
  });

  GeneralConfigEntity copyWith({
    List<PaymentMethodEntity>? paymentMethods,
    List<CurrencyEntity>? currencies,
    List<TaxEntity>? taxes,
    String? selectedPrincipalCurrency,
    bool? showSecondaryCurrency,
    bool? isManualRate,
  }) {
    return GeneralConfigEntity(
      paymentMethods: paymentMethods ?? this.paymentMethods,
      currencies: currencies ?? this.currencies,
      taxes: taxes ?? this.taxes,
      selectedPrincipalCurrency:
          selectedPrincipalCurrency ?? this.selectedPrincipalCurrency,
      showSecondaryCurrency:
          showSecondaryCurrency ?? this.showSecondaryCurrency,
      isManualRate: isManualRate ?? this.isManualRate,
    );
  }

  @override
  List<Object?> get props => [
        paymentMethods,
        currencies,
        taxes,
        selectedPrincipalCurrency,
        showSecondaryCurrency,
        isManualRate,
      ];

  @override
  String toString() {
    return 'GeneralConfigEntity(paymentMethods: $paymentMethods, currencies: $currencies, taxes: $taxes, selectedPrincipalCurrency: $selectedPrincipalCurrency, showSecondaryCurrency: $showSecondaryCurrency, isManualRate: $isManualRate)';
  }
}
