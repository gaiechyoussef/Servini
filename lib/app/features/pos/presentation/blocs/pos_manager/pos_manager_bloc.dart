import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';

class POSManagerBloc extends Bloc<POSManagerEvent, POSManagerState> {
  final PaymentBloc paymentBloc;
  final TableBloc tableBloc;
  final OrderBloc orderBloc;
  final AssistBloc assistBloc;

  POSManagerBloc({
    required this.paymentBloc,
    required this.tableBloc,
    required this.orderBloc,
    required this.assistBloc,
  }) : super(POSManagerInitial()) {
    on<InitializePOS>(_onInitializePOS);
    on<ChangeMode>(_onChangeMode);
    on<SelectTableForOrder>(_onSelectTableForOrder);
    on<InitializePaymentFlow>(_onInitializePaymentFlow);
    on<CompletePayment>(_onCompletePayment);
    on<CompleteOrder>(_onCompleteOrder);
    on<CancelOrderFlow>(_onCancelOrderFlow);
    on<NavigateToBalance>(_onNavigateToBalance);
    on<SelectQuickAction>(_onSelectQuickAction);
    on<ClearQuickAction>(_onClearQuickAction);
    on<NavigateToSelectedTableScreen>(_onNavigateToSelectedTableScreen);
    on<NavigateToTableOverview>(_onNavigateToTableOverview);
    on<ChangeSelectedTableScreenPage>(_onChangeSelectedTableScreenPage);
  }

  void _onInitializePOS(
    InitializePOS event,
    Emitter<POSManagerState> emit,
  ) {
    emit(const POSManagerActive());
    tableBloc.add(const InitializeTables());
    assistBloc.add(const InitializeAssistRequests());
    orderBloc.add(LoadCatalogueMenu());
  }

  void _onChangeMode(
    ChangeMode event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    int newPage = currentState.currentPage;

    if (event.mode == 'order') {
      final tableState = tableBloc.state;
      String? tableNumber;
      if (tableState is TableActive) {
        tableNumber = tableState.selectedTable;
      }

      final orderState = orderBloc.state;
      if (orderState is! OrderActive) {
        orderBloc.add(InitializeOrderSession(tableNumber: tableNumber));
      }

      if (orderState is OrderActive && orderState.catalogue == null) {
        orderBloc.add(LoadCatalogueMenu());
      }

      newPage = 0; // Stay on main content page for order mode
    } else if (event.mode == 'payment' || event.mode == 'refund') {
      newPage = 1; // Navigate to payment container
      
      // Initialize payment flow when switching to payment mode
      final tableState = tableBloc.state;
      if (tableState is TableActive) {
        final selectedTable = tableState.selectedTable;
        if (selectedTable != null && selectedTable != 'QUICK-ORDER') {
          // Get table orders
          final table = tableState.tables[selectedTable];
          if (table != null && table.orders.isNotEmpty) {
            final tableOrders = <String, OrderItem>{};
            for (final order in table.orders) {
              final isOrderPaid = order.status == OrderStatus.paid || order.status.name == 'paid';
              for (final posItem in order.items) {
                final orderItem = OrderItem(
                  id: posItem.id,
                  name: posItem.name,
                  quantity: posItem.quantity,
                  price: posItem.price,
                  extras: posItem.extras,
                  notes: posItem.notes,
                  isPaid: isOrderPaid,
                );
                tableOrders['${order.id}_${posItem.id}'] = orderItem;
              }
            }
            
            // Initialize payment flow with table orders
            paymentBloc.add(InitializePaymentSession(
              tableNumber: selectedTable,
              orderItems: tableOrders,
              isRefundMode: event.mode == 'refund',
            ));
            
            // Update state with selectedTableForPayment
            emit(currentState.copyWith(
              mode: event.mode,
              currentPage: newPage,
              selectedTableForPayment: selectedTable,
            ));
            return; // Early return to avoid double emit
          }
        }
      }
    } else {
      newPage = 0;
    }

    emit(currentState.copyWith(
      mode: event.mode,
      currentPage: newPage,
    ));
  }

  void _onSelectTableForOrder(
    SelectTableForOrder event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    final tableState = tableBloc.state;

    if (tableState is! TableActive) return;

    if (tableState.selectedTable == 'QUICK-ORDER') {
      orderBloc.add(ClearOrder());
    }

    if (tableState.selectedTable == event.tableNumber) {
      tableBloc.add(const DeselectTable());
      emit(currentState.copyWith(
        selectedTableForPayment: null,
        mode: 'select',
      ));
    } else {
      tableBloc.add(SelectTable(event.tableNumber));

      final table = tableState.tables[event.tableNumber];
      String? selectedTableForPayment;
      if (table != null && table.orders.isNotEmpty) {
        selectedTableForPayment = event.tableNumber;
      }

      String newMode = 'select';
      if (event.tableNumber != 'QUICK-ORDER') {
        if (table != null && table.hasAssistRequest) {
          newMode = 'assist';
        }

        if (currentState.mode == 'order' || currentState.mode == 'select') {
          final orderState = orderBloc.state;
          if (orderState is! OrderActive) {
            orderBloc
                .add(InitializeOrderSession(tableNumber: event.tableNumber));
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final currentOrderState = orderBloc.state;
              if (currentOrderState is OrderActive &&
                  currentOrderState.catalogue == null) {
                orderBloc.add(LoadCatalogueMenu());
              }
            });
          }
        }
      } else {
        orderBloc.add(InitializeOrderSession(tableNumber: 'QUICK-ORDER'));
        final orderState = orderBloc.state;
        if (orderState is! OrderActive || orderState.catalogue == null) {
          orderBloc.add(LoadCatalogueMenu());
        }
      }

      emit(currentState.copyWith(
        selectedTableForPayment: selectedTableForPayment,
        mode: newMode,
      ));
    }
  }

  void _onInitializePaymentFlow(
    InitializePaymentFlow event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;
    final currentState = state as POSManagerActive;

    // Initialize payment session
    paymentBloc.add(InitializePaymentSession(
      tableNumber: event.tableNumber,
      orderItems: event.orderItems,
      isRefundMode: event.isRefundMode,
      refundItems: event.refundItems ?? [],
      refundReason: event.refundReason ?? '',
    ));

    // Update state with selectedTableForPayment to ensure UI shows correct content
    emit(currentState.copyWith(
      selectedTableForPayment: event.tableNumber,
    ));
  }

  void _onCompletePayment(
    CompletePayment event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    paymentBloc.add(ResetPaymentSession());
    orderBloc.add(ClearOrder());

    emit(currentState.copyWith(
      mode: 'select',
      currentPage: 0, // retrun to table overview
      selectedTableForPayment: null,
      refundItems: [],
      refundReason: '',
    ));
  }

  void _onCompleteOrder(
    CompleteOrder event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    orderBloc.add(ConfirmOrder());
    orderBloc.add(ClearOrder());

    emit(currentState.copyWith(mode: 'select'));
  }

  void _onCancelOrderFlow(
    CancelOrderFlow event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    orderBloc.add(CancelOrder());

    emit(currentState.copyWith(mode: 'select'));
  }

  void _onNavigateToBalance(
    NavigateToBalance event,
    Emitter<POSManagerState> emit,
  ) {}

  void _onSelectQuickAction(
    SelectQuickAction event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    emit(currentState.copyWith(selectedQuickAction: event.action));
  }

  void _onClearQuickAction(
    ClearQuickAction event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    emit(currentState.copyWith(clearQuickAction: true));
  }

  void _onNavigateToSelectedTableScreen(
    NavigateToSelectedTableScreen event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    emit(currentState.copyWith(currentPage: 1));
  }

  void _onNavigateToTableOverview(
    NavigateToTableOverview event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    tableBloc.add(const DeselectTable());

    emit(currentState.copyWith(
      mode: 'select',
      currentPage: 0,
      selectedTableForPayment: null,
      clearQuickAction: true,
      selectedTableScreenPageIndex: 0,
    ));
  }

  void _onChangeSelectedTableScreenPage(
    ChangeSelectedTableScreenPage event,
    Emitter<POSManagerState> emit,
  ) {
    if (state is! POSManagerActive) return;

    final currentState = state as POSManagerActive;
    emit(currentState.copyWith(selectedTableScreenPageIndex: event.index));
  }

  void refreshTables() {
    tableBloc.add(const RefreshTables());
  }
}
