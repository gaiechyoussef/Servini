import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(PaymentInitial()) {
    on<InitializePaymentSession>(_onInitializePaymentSession);
    on<SelectPaymentType>(_onSelectPaymentType);
    on<SelectPaymentMethod>(_onSelectPaymentMethod);
    on<SelectSplitMode>(_onSelectSplitMode);
    on<UpdatePersonSelection>(_onUpdatePersonSelection);
    on<AddTip>(_onAddTip);
    on<AddDiscount>(_onAddDiscount);
    on<SelectCustomer>(_onSelectCustomer);
    on<SelectOffer>(_onSelectOffer);
    on<SetOrderType>(_onSetOrderType);
    on<ProcessPayment>(_onProcessPayment);
    on<CancelPayment>(_onCancelPayment);
    on<ResetPaymentSession>(_onResetPaymentSession);
  }

  void _onInitializePaymentSession(
    InitializePaymentSession event,
    Emitter<PaymentState> emit,
  ) {
    print('DEBUG: PaymentBloc - Initializing payment session');
    print('DEBUG: Event tableNumber: ${event.tableNumber}');
    print('DEBUG: Event orderItems: ${event.orderItems}');

    try {
      final session = PaymentSession(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        tableNumber: event.tableNumber,
        orderItems: event.orderItems,
        createdAt: DateTime.now(),
        paymentType: PaymentType.cash,
        paymentMethod: PaymentMethod.all,
        splitMode: SplitMode.none,
        selectedPersons: {},
        discountAmount: 0.0,
        tipAmount: 0.0,
        taxAmount: 0.0,
        status: PaymentStatus.pending,
        customerId: null,
        offerId: null,
        itemDiscounts: {},
        discountType: null,
      );

      print('DEBUG: Created session: $session');
      emit(PaymentSessionActive(session));
      print('DEBUG: Emitted PaymentSessionActive state');
    } catch (e) {
      print('DEBUG: Error creating session: $e');
      final errorSession = PaymentSession(
        id: 'error_session',
        tableNumber: event.tableNumber,
        orderItems: {},
        createdAt: DateTime.now(),
        paymentType: PaymentType.cash,
        paymentMethod: PaymentMethod.all,
        splitMode: SplitMode.none,
        selectedPersons: {},
        discountAmount: 0.0,
        tipAmount: 0.0,
        taxAmount: 0.0,
        status: PaymentStatus.failed,
        customerId: null,
        offerId: null,
        itemDiscounts: {},
        discountType: null,
      );
      emit(PaymentFailed(errorSession, e.toString()));
    }
  }

  void _onSelectPaymentType(
    SelectPaymentType event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        paymentType: event.paymentType,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onSelectPaymentMethod(
    SelectPaymentMethod event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        paymentMethod: event.paymentMethod,
        splitMode: event.paymentMethod == PaymentMethod.all
            ? SplitMode.none
            : currentSession.splitMode,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onSelectSplitMode(
    SelectSplitMode event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        splitMode: event.splitMode,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onUpdatePersonSelection(
    UpdatePersonSelection event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        selectedPersons: event.selectedPersons,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onAddTip(
    AddTip event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        tipAmount: event.tipAmount,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onAddDiscount(
    AddDiscount event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        discountType: event.discountType,
        discountAmount: event.discountAmount,
        itemDiscounts: event.itemDiscounts ?? currentSession.itemDiscounts,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onSelectCustomer(
    SelectCustomer event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        customerId: event.customerId,
        paymentType: PaymentType.debiteur,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onSelectOffer(
    SelectOffer event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        offerId: event.offerId,
        paymentType: PaymentType.offre,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onSetOrderType(
    SetOrderType event,
    Emitter<PaymentState> emit,
  ) {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;
      final updatedSession = currentSession.copyWith(
        orderType: event.orderType,
      );
      emit(PaymentSessionActive(updatedSession));
    }
  }

  void _onProcessPayment(
    ProcessPayment event,
    Emitter<PaymentState> emit,
  ) async {
    if (state is PaymentSessionActive) {
      final currentSession = (state as PaymentSessionActive).session;

      emit(PaymentProcessing(currentSession));

      try {
        await Future.delayed(const Duration(seconds: 2));

        final transactionId = 'TXN_${DateTime.now().millisecondsSinceEpoch}';
        final completedSession = currentSession.copyWith(
          status: PaymentStatus.completed,
        );

        emit(PaymentCompleted(completedSession, transactionId));
      } catch (e) {
        emit(PaymentFailed(currentSession, e.toString()));
      }
    }
  }

  void _onCancelPayment(
    CancelPayment event,
    Emitter<PaymentState> emit,
  ) {
    emit(PaymentCancelled());
  }

  void _onResetPaymentSession(
    ResetPaymentSession event,
    Emitter<PaymentState> emit,
  ) {
    emit(PaymentInitial());
  }
}
