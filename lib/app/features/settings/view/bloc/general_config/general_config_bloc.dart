import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/payment_method_enum.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/app/features/settings/domain/entities/payment_method_entity.dart';
import 'package:srp/app/features/settings/domain/entities/currency_entity.dart';
import 'package:srp/app/features/settings/domain/entities/tax_entity.dart';
import 'package:srp/config/utils/snack_bar_utils.dart';
import 'package:srp/core/network/app_interceptor.dart';
import 'package:srp/core/network/mutations/mutations.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';
import 'package:srp/generated/l10n.dart';
import 'general_config_event.dart';
import 'general_config_state.dart';

class GeneralConfigBloc extends Bloc<GeneralConfigEvent, GeneralConfigState> {
  late final GraphQLClient _graphQLClient;

  GeneralConfigBloc({
    required String graphqlEndpoint,
  }) : super(const GeneralConfigState()) {
    _graphQLClient = GraphQLClientFactory.createClient(
      onRequest: (request) {},
      onResponse: (response) {
        if (response.errors != null && response.errors!.isNotEmpty) {}
      },
      onError: (error) {},
    );

    on<LoadPaymentMethods>(_onLoadPaymentMethods);
    on<TogglePaymentMethod>(_onTogglePaymentMethod);
    on<AddPaymentMethod>(_onAddPaymentMethod);
    on<UpdatePaymentMethod>(_onUpdatePaymentMethod);
    on<SaveGeneralConfig>(_onSaveGeneralConfig);
    on<SavePaymentMethodDirectly>(_onSavePaymentMethodDirectly);

    on<LoadCurrencies>(_onLoadCurrencies);
    on<ChangePrincipalCurrency>(_onChangePrincipalCurrency);
    on<ToggleSecondaryCurrency>(_onToggleSecondaryCurrency);
    on<ChangeRateType>(_onChangeRateType);
    on<ToggleCurrency>(_onToggleCurrency);
    on<AddCurrency>(_onAddCurrency);
    on<UpdateCurrency>(_onUpdateCurrency);

    on<LoadTaxes>(_onLoadTaxes);
    on<ToggleTax>(_onToggleTax);
    on<StartAddingPaymentMethod>(_onStartAddingPaymentMethod);
    on<CancelAddingPaymentMethod>(_onCancelAddingPaymentMethod);
    on<StartEditingPaymentMethod>(_onStartEditingPaymentMethod);
    on<CancelEditingPaymentMethod>(_onCancelEditingPaymentMethod);
    on<ToggleNewPaymentMethodActive>(_onToggleNewPaymentMethodActive);
    on<ToggleEditPaymentMethodActive>(_onToggleEditPaymentMethodActive);

    add(LoadPaymentMethods());
    add(LoadCurrencies());
    add(LoadTaxes());
  }
  final TextEditingController newPaymentMethodNameController =
      TextEditingController();

  final TextEditingController editPaymentMethodNameController =
      TextEditingController();

  void _onSavePaymentMethodDirectly(
      SavePaymentMethodDirectly event, Emitter<GeneralConfigState> emit) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(createPaymentMethod),
          variables: {
            'input': [
              {
                'name': event.name,
                'icon': event.icon,
                'isActive': event.isActive,
              }
            ]
          },
          context: Context.fromList([
            HttpLinkHeaders(
              headers: {
                'Accept': 'application/graphql-response+json',
                'Content-Type': 'application/json',
                'Authorization':
                    "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
              },
            ),
          ]),
        ),
      );

      if (result.hasException) {
        String errorMessage = 'Failed to create payment method';
        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        }

        showSnackBar(
          message: errorMessage,
          type: SnackBarType.error,
        );

        emit(state.copyWith(errorMessage: errorMessage));
        return;
      }

      // Reload payment methods to get the updated list with new ID
      add(LoadPaymentMethods());

      showSnackBar(
        message: 'Payment method saved successfully!',
        type: SnackBarType.success,
      );

      emit(state.copyWith(
        successMessage: 'Payment method saved successfully!',
        errorMessage: null,
      ));
    } catch (e) {
      final errorMessage = 'Failed to save payment method: ${e.toString()}';

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      emit(state.copyWith(errorMessage: errorMessage));
    }
  }

  PaymentMethodEnum? _mapNameToEnum(String name) {
    try {
      return PaymentMethodEnum.values.firstWhere(
        (e) => e.name == name,
      );
    } catch (e) {
      return null;
    }
  }

  String _getIconForMethod(PaymentMethodEnum method) {
    switch (method) {
      case PaymentMethodEnum.cash:
        return 'ic_cash.svg';
      case PaymentMethodEnum.card:
        return 'ic_credit_card.svg';
      case PaymentMethodEnum.online_payment:
        return 'ic_digital_payment.svg';
      case PaymentMethodEnum.gift_card:
        return 'ic_tickets.svg';
      case PaymentMethodEnum.other:
        return 'ic_default_payment_method.svg';
    }
  }

  void _onStartAddingPaymentMethod(
      StartAddingPaymentMethod event, Emitter<GeneralConfigState> emit) {
    newPaymentMethodNameController.clear();
    emit(state.copyWith(
      isAddingPaymentMethod: true,
      newPaymentMethodIsActive: false,
    ));
  }

  void _onCancelAddingPaymentMethod(
      CancelAddingPaymentMethod event, Emitter<GeneralConfigState> emit) {
    newPaymentMethodNameController.clear();
    emit(state.copyWith(
      isAddingPaymentMethod: false,
      newPaymentMethodIsActive: false,
    ));
  }

  void _onStartEditingPaymentMethod(
      StartEditingPaymentMethod event, Emitter<GeneralConfigState> emit) {
    editPaymentMethodNameController.text = event.paymentMethod.name;
    emit(state.copyWith(
      isEditingPaymentMethod: true,
      editingPaymentMethodIndex: event.index,
      editPaymentMethodIsActive: event.paymentMethod.isActive,
    ));
  }

  void _onCancelEditingPaymentMethod(
      CancelEditingPaymentMethod event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(
      isEditingPaymentMethod: false,
      editingPaymentMethodIndex: null,
      editPaymentMethodIsActive: false,
    ));
  }

  void _onToggleNewPaymentMethodActive(
      ToggleNewPaymentMethodActive event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(newPaymentMethodIsActive: event.isActive));
  }

  void _onToggleEditPaymentMethodActive(
      ToggleEditPaymentMethodActive event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(editPaymentMethodIsActive: event.isActive));
  }

  void _onLoadPaymentMethods(
      LoadPaymentMethods event, Emitter<GeneralConfigState> emit) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(document: gql(getAllPayementMethods)),
      );

      if (result.hasException) {
        final errorMsg = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors.first.message
            : generalErrorMessage;
        showSnackBar(message: errorMsg, type: SnackBarType.error);
        emit(state.copyWith(paymentMethods: []));
        return;
      }

      final data = result.data?['getManyPaymentMethodList']['data'];
      if (data == null || data.isEmpty) {
        emit(state.copyWith(paymentMethods: []));
        return;
      }

      final paymentMethods = data
          .map((item) {
            final id = item['id'] as String?;
            final name = item['name'] as String?;
            final isActive = item['isActive'] as bool? ?? false;
            final icon = item['icon'] as String?;

            if (id == null || name == null) return null;

            final enumValue = _mapNameToEnum(name);
            final method = enumValue ?? PaymentMethodEnum.other;

            return PaymentMethodEntity(
              id: id,
              name: name,
              icon: icon ?? _getIconForMethod(method),
              isActive: isActive,
              method: method,
            );
          })
          .whereType<PaymentMethodEntity>()
          .toList();

      emit(state.copyWith(paymentMethods: paymentMethods));
    } catch (e) {
      showSnackBar(
        message: '$generalErrorMessage ${e.toString()}',
        type: SnackBarType.error,
      );
      emit(
        state.copyWith(paymentMethods: []),
      );
    }
  }

  void _onTogglePaymentMethod(
      TogglePaymentMethod event, Emitter<GeneralConfigState> emit) {
    final updatedPaymentMethods =
        List<PaymentMethodEntity>.from(state.paymentMethods);
    updatedPaymentMethods[event.index] =
        updatedPaymentMethods[event.index].copyWith(
      isActive: event.isActive,
    );

    emit(state.copyWith(paymentMethods: updatedPaymentMethods));
  }

  void _onAddPaymentMethod(
      AddPaymentMethod event, Emitter<GeneralConfigState> emit) {
    if (event.name.trim().isEmpty) {
      emit(state.copyWith(errorMessage: 'Payment method name is required'));
      return;
    }

    final newPaymentMethod = PaymentMethodEntity(
      id: null, // No ID for new methods until saved
      name: event.name.trim(),
      icon: event.icon.trim().isEmpty
          ? _getIconForMethod(PaymentMethodEnum.other)
          : event.icon.trim(),
      isActive: event.isActive,
      method: PaymentMethodEnum.other,
      isPending: true,
    );

    final updatedPaymentMethods =
        List<PaymentMethodEntity>.from(state.paymentMethods)
          ..add(newPaymentMethod);

    emit(state.copyWith(
      paymentMethods: updatedPaymentMethods,
      errorMessage: null,
    ));

    showSnackBar(
      message: 'Payment method added. Click Save to persist changes.',
      type: SnackBarType.success,
    );
  }

  void _onUpdatePaymentMethod(
      UpdatePaymentMethod event, Emitter<GeneralConfigState> emit) async {
    if (editPaymentMethodNameController.text.trim().isEmpty) {
      showSnackBar(
        message: Localized.current.payment_method_name_cannot_be_empty,
        type: SnackBarType.error,
      );
    } else {
      final currentMethod = state.paymentMethods[event.index];

      if (currentMethod.id == null || currentMethod.id!.isEmpty) {
        // If no ID, just update locally (it's a new method not yet saved)
        final updatedPaymentMethods =
            List<PaymentMethodEntity>.from(state.paymentMethods);

        updatedPaymentMethods[event.index] = PaymentMethodEntity(
          id: null,
          name: event.name.trim(),
          icon: event.icon.trim(),
          isActive: event.isActive,
          method: currentMethod.method,
          isPending: true,
        );

        emit(state.copyWith(
          paymentMethods: updatedPaymentMethods,
          errorMessage: null,
        ));
      }

      // If has ID, call the API to update immediately
      try {
        final result = await _graphQLClient.mutate(
          MutationOptions(
            document: gql(updatePaymentMethodMutation),
            variables: {
              'updatePaymentMethodId': currentMethod.id!,
              'input': {
                'name': event.name.trim(),
                'icon': event.icon.trim(),
                'isActive': event.isActive,
              }
            },
            context: Context.fromList([
              HttpLinkHeaders(
                headers: {
                  'Accept': 'application/graphql-response+json',
                  'Content-Type': 'application/json',
                  'Authorization':
                      "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
                },
              ),
            ]),
          ),
        );

        if (result.hasException) {
          String errorMessage = 'Failed to update payment method';
          if (result.exception?.graphqlErrors.isNotEmpty == true) {
            errorMessage = result.exception!.graphqlErrors.first.message;
          }

          showSnackBar(
            message: errorMessage,
            type: SnackBarType.error,
          );

          emit(state.copyWith(errorMessage: errorMessage));
          return;
        }

        final updatedPaymentMethods =
            List<PaymentMethodEntity>.from(state.paymentMethods);

        updatedPaymentMethods[event.index] = PaymentMethodEntity(
          id: currentMethod.id,
          name: event.name.trim(),
          icon: event.icon.trim(),
          isActive: event.isActive,
          method: currentMethod.method,
        );

        emit(state.copyWith(
          paymentMethods: updatedPaymentMethods,
          errorMessage: null,
        ));

        showSnackBar(
          message: 'Payment method updated successfully',
          type: SnackBarType.success,
        );
      } catch (e) {
        final errorMessage = 'Failed to update payment method: ${e.toString()}';

        showSnackBar(
          message: errorMessage,
          type: SnackBarType.error,
        );

        emit(state.copyWith(errorMessage: errorMessage));
      }
    }
  }

  void _onSaveGeneralConfig(
      SaveGeneralConfig event, Emitter<GeneralConfigState> emit) async {
    emit(state.copyWith(
        isSaving: true, errorMessage: null, successMessage: null));

    try {
      final validationErrors = _validateData();
      if (validationErrors.isNotEmpty) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: validationErrors.first,
        ));
        showSnackBar(
          message: validationErrors.first,
          type: SnackBarType.error,
        );
        return;
      }

      // Save pending payment methods to server
      await _savePendingPaymentMethods(emit);

      // Save other data
      await _saveDataToServer();

      // Reload payment methods to get updated IDs from server
      add(LoadPaymentMethods());

      emit(state.copyWith(
        isSaving: false,
        successMessage: 'Configuration saved successfully!',
        errorMessage: null,
      ));

      showSnackBar(
        message: 'Configuration saved successfully!',
        type: SnackBarType.success,
      );
    } catch (e) {
      final errorMessage = 'Failed to save configuration: ${e.toString()}';
      emit(state.copyWith(
        isSaving: false,
        errorMessage: errorMessage,
      ));
      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );
    }
  }

  Future<void> _savePendingPaymentMethods(
      Emitter<GeneralConfigState> emit) async {
    final pendingMethods = state.paymentMethods
        .where((method) => method.isPending == true)
        .toList();

    if (pendingMethods.isEmpty) return;

    for (final method in pendingMethods) {
      try {
        final result = await _graphQLClient.mutate(
          MutationOptions(
            document: gql(createPaymentMethod),
            variables: {
              'input': [
                {
                  'name': method.name,
                  'icon': method.icon,
                  'isActive': method.isActive,
                }
              ]
            },
            context: Context.fromList([
              HttpLinkHeaders(
                headers: {
                  'Accept': 'application/graphql-response+json',
                  'Content-Type': 'application/json',
                  'Authorization':
                      "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
                },
              ),
            ]),
          ),
        );

        if (result.hasException) {
          String errorMessage =
              'Failed to create payment method: ${method.name}';
          if (result.exception?.graphqlErrors.isNotEmpty == true) {
            errorMessage = result.exception!.graphqlErrors.first.message;
          }
          throw Exception(errorMessage);
        }

        // Get the new ID from response if available
        final responseData = result.data?['createPaymentMethod'];
        String? newId;
        if (responseData != null) {
          if (responseData is List && responseData.isNotEmpty) {
            newId = responseData[0]['id'] as String?;
          } else if (responseData is Map) {
            newId = responseData['id'] as String?;
          }
        }

        // Mark as no longer pending
        final index = state.paymentMethods.indexOf(method);
        if (index != -1) {
          final updatedMethods =
              List<PaymentMethodEntity>.from(state.paymentMethods);
          updatedMethods[index] = method.copyWith(
            isPending: false,
            id: newId,
          );
          emit(state.copyWith(paymentMethods: updatedMethods));
        }
      } catch (e) {
        rethrow;
      }
    }
  }

  List<String> _validateData() {
    final errors = <String>[];

    for (final paymentMethod in state.paymentMethods) {
      if (paymentMethod.name.trim().isEmpty) {
        errors.add('Payment method name cannot be empty');
        break;
      }
      if (paymentMethod.icon.trim().isEmpty) {
        errors.add('Payment method icon cannot be empty');
        break;
      }
    }

    for (final currency in state.currencies) {
      if (currency.code.trim().isEmpty) {
        errors.add('Currency code cannot be empty');
        break;
      }
      if (currency.name.trim().isEmpty) {
        errors.add('Currency name cannot be empty');
        break;
      }
      if (currency.rate.trim().isEmpty) {
        errors.add('Currency rate cannot be empty');
        break;
      }
    }

    for (final tax in state.taxes) {
      if (tax.name.trim().isEmpty) {
        errors.add('Tax name cannot be empty');
        break;
      }
      if (tax.rate.trim().isEmpty) {
        errors.add('Tax rate cannot be empty');
        break;
      }
    }

    return errors;
  }

  Future<void> _saveDataToServer() async {
    await Future.delayed(const Duration(seconds: 1));
  }

  void _onLoadCurrencies(
      LoadCurrencies event, Emitter<GeneralConfigState> emit) {
    final currencies = [
      const CurrencyEntity(
        code: 'TND',
        rate: '1 TND',
        name: 'Tunisian dinar',
        isActive: true,
      ),
      const CurrencyEntity(
        code: 'EUR',
        rate: '1 EUR ≈ 3,4 TND',
        name: 'Tunisian dinar',
        isActive: true,
      ),
      const CurrencyEntity(
        code: 'USD',
        rate: '1 USD ≈ 2,8 TND',
        name: 'Tunisian dinar',
        isActive: false,
      ),
    ];

    emit(state.copyWith(currencies: currencies));
  }

  void _onChangePrincipalCurrency(
      ChangePrincipalCurrency event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(selectedPrincipalCurrency: event.currency));
  }

  void _onToggleSecondaryCurrency(
      ToggleSecondaryCurrency event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(showSecondaryCurrency: event.showSecondary));
  }

  void _onChangeRateType(
      ChangeRateType event, Emitter<GeneralConfigState> emit) {
    emit(state.copyWith(isManualRate: event.isManual));
  }

  void _onToggleCurrency(
      ToggleCurrency event, Emitter<GeneralConfigState> emit) {
    final updatedCurrencies = List<CurrencyEntity>.from(state.currencies);
    updatedCurrencies[event.index] = updatedCurrencies[event.index].copyWith(
      isActive: event.isActive,
    );

    emit(state.copyWith(currencies: updatedCurrencies));
  }

  void _onAddCurrency(AddCurrency event, Emitter<GeneralConfigState> emit) {
    if (event.code.trim().isEmpty ||
        event.name.trim().isEmpty ||
        event.rate.trim().isEmpty) {
      emit(state.copyWith(errorMessage: 'All currency fields are required'));
      return;
    }

    final newCurrency = CurrencyEntity(
      code: event.code.trim(),
      rate: event.rate.trim(),
      name: event.name.trim(),
      isActive: event.isActive,
    );

    final updatedCurrencies = List<CurrencyEntity>.from(state.currencies)
      ..add(newCurrency);
    emit(state.copyWith(currencies: updatedCurrencies, errorMessage: null));
  }

  void _onUpdateCurrency(
      UpdateCurrency event, Emitter<GeneralConfigState> emit) {
    if (event.code.trim().isEmpty ||
        event.name.trim().isEmpty ||
        event.rate.trim().isEmpty) {
      emit(state.copyWith(errorMessage: 'All currency fields are required'));
      return;
    }

    final updatedCurrency = CurrencyEntity(
      code: event.code.trim(),
      rate: event.rate.trim(),
      name: event.name.trim(),
      isActive: event.isActive,
    );

    final updatedCurrencies = List<CurrencyEntity>.from(state.currencies);
    updatedCurrencies[event.index] = updatedCurrency;

    emit(state.copyWith(currencies: updatedCurrencies, errorMessage: null));
  }

  void _onLoadTaxes(LoadTaxes event, Emitter<GeneralConfigState> emit) {
    final taxes = [
      const TaxEntity(name: 'TVA 19%', rate: '19%', isActive: true),
      const TaxEntity(name: 'TVA 7%', rate: '7%', isActive: false),
      const TaxEntity(name: 'TVA 13%', rate: '13%', isActive: false),
    ];

    emit(state.copyWith(taxes: taxes));
  }

  void _onToggleTax(ToggleTax event, Emitter<GeneralConfigState> emit) {
    final updatedTaxes = List<TaxEntity>.from(state.taxes);
    updatedTaxes[event.index] = updatedTaxes[event.index].copyWith(
      isActive: event.isActive,
    );

    emit(state.copyWith(taxes: updatedTaxes));
  }
}
