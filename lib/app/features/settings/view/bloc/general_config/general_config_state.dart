import 'package:equatable/equatable.dart';
import 'package:srp/app/features/settings/domain/entities/payment_method_entity.dart';
import 'package:srp/app/features/settings/domain/entities/currency_entity.dart';
import 'package:srp/app/features/settings/domain/entities/tax_entity.dart';

class GeneralConfigState extends Equatable {
  final List<PaymentMethodEntity> paymentMethods;
  final List<CurrencyEntity> currencies;
  final List<TaxEntity> taxes;
  final String selectedPrincipalCurrency;
  final bool showSecondaryCurrency;
  final bool isManualRate;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final String? successMessage;

  // Payment method editing/adding state
  final bool isAddingPaymentMethod;
  final bool isEditingPaymentMethod;
  final int? editingPaymentMethodIndex;
  final bool newPaymentMethodIsActive;
  final bool editPaymentMethodIsActive;

  const GeneralConfigState({
    this.paymentMethods = const [],
    this.currencies = const [],
    this.taxes = const [],
    this.selectedPrincipalCurrency = 'TND',
    this.showSecondaryCurrency = true,
    this.isManualRate = true,
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.successMessage,
    this.isAddingPaymentMethod = false,
    this.isEditingPaymentMethod = false,
    this.editingPaymentMethodIndex,
    this.newPaymentMethodIsActive = false,
    this.editPaymentMethodIsActive = false,
  });

  GeneralConfigState copyWith({
    List<PaymentMethodEntity>? paymentMethods,
    List<CurrencyEntity>? currencies,
    List<TaxEntity>? taxes,
    String? selectedPrincipalCurrency,
    bool? showSecondaryCurrency,
    bool? isManualRate,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    String? successMessage,
    bool? isAddingPaymentMethod,
    bool? isEditingPaymentMethod,
    int? editingPaymentMethodIndex,
    bool? newPaymentMethodIsActive,
    bool? editPaymentMethodIsActive,
  }) {
    return GeneralConfigState(
      paymentMethods: paymentMethods ?? this.paymentMethods,
      currencies: currencies ?? this.currencies,
      taxes: taxes ?? this.taxes,
      selectedPrincipalCurrency:
          selectedPrincipalCurrency ?? this.selectedPrincipalCurrency,
      showSecondaryCurrency:
          showSecondaryCurrency ?? this.showSecondaryCurrency,
      isManualRate: isManualRate ?? this.isManualRate,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      successMessage: successMessage,
      isAddingPaymentMethod:
          isAddingPaymentMethod ?? this.isAddingPaymentMethod,
      isEditingPaymentMethod:
          isEditingPaymentMethod ?? this.isEditingPaymentMethod,
      editingPaymentMethodIndex: editingPaymentMethodIndex,
      newPaymentMethodIsActive:
          newPaymentMethodIsActive ?? this.newPaymentMethodIsActive,
      editPaymentMethodIsActive:
          editPaymentMethodIsActive ?? this.editPaymentMethodIsActive,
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
        isLoading,
        isSaving,
        errorMessage,
        successMessage,
        isAddingPaymentMethod,
        isEditingPaymentMethod,
        editingPaymentMethodIndex,
        newPaymentMethodIsActive,
        editPaymentMethodIsActive,
      ];
}
