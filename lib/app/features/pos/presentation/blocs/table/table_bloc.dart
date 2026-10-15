import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/table.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_state.dart';

class TableBloc extends Bloc<TableEvent, TableState> {
  TableBloc() : super(TableInitial()) {
    on<InitializeTables>(_onInitializeTables);
    on<SelectTable>(_onSelectTable);
    on<DeselectTable>(_onDeselectTable);
    on<UpdateTableStatus>(_onUpdateTableStatus);
    on<AddTableOrder>(_onAddTableOrder);
    on<TransferTableToTable>(_onTransferTableToTable);
    on<TransferCustomersToTable>(_onTransferCustomersToTable);
    on<UpdateTableOrders>(_onUpdateTableOrders);
    on<RequestAssist>(_onRequestAssist);
    on<ClearAssistRequest>(_onClearAssistRequest);
    on<RefreshTables>(_onRefreshTables);

    on<FilterTablesByZone>(_onFilterTablesByZone);
    on<FilterTablesByStatus>(_onFilterTablesByStatus);
    on<ClearFilters>(_onClearFilters);
  }

  void _onInitializeTables(
    InitializeTables event,
    Emitter<TableState> emit,
  ) {
    try {
      final tables = <String, PosTable>{};
      final random = Random();

      for (int i = 1; i <= 24; i++) {
        final tableNumber = 'T1-${i.toString().padLeft(2, '0')}';

        TableStatus status;
        List<Order> orders = [];

        if (i == 1) {
          status = TableStatus.occupied;
          orders = _createShowcaseOrders(tableNumber);
        } else if (i <= 5) {
          status = TableStatus.newOrder;
          orders = _createMixedTestOrders(tableNumber, true);
        } else if (i <= 7) {
          status = TableStatus.ready;
          orders = _createMixedTestOrders(tableNumber, true);
        } else if (i <= 10) {
          status = TableStatus.reserved;
        } else if (i <= 12) {
          status = TableStatus.paid;
          orders = _createTestOrders(tableNumber, true);
        } else if (i <= 15) {
          status = TableStatus.served;
          orders = _createTestOrders(tableNumber, true);
        } else {
          status = TableStatus.empty;
        }

        final orderCount = orders.length;
        final total = orders.fold<double>(
          0.0,
          (sum, order) => sum + order.total,
        );
        final duration =
            status != TableStatus.empty ? random.nextInt(120).toDouble() : null;

        final table = PosTable(
          id: 'table_$i',
          number: tableNumber,
          status: status,
          guestCount:
              status != TableStatus.empty && status != TableStatus.reserved
                  ? (i % 4) + 1
                  : null,
          occupiedAt: status != TableStatus.empty
              ? DateTime.now().subtract(Duration(minutes: random.nextInt(120)))
              : null,
          hasAssistRequest:
              ['T1-13', 'T1-14', 'T1-05', 'T1-08'].contains(tableNumber),
          duration: duration,
          orderCount: orderCount,
          total: total > 0 ? total : null,
          orders: orders,
          zone: i <= 12 ? 'First floor (01-20)' : 'Second floor (20-40)',
        );

        tables[tableNumber] = table;
      }

      emit(TableActive(tables: tables));
    } catch (e) {
      emit(TableError(e.toString()));
    }
  }

  List<Order> _createShowcaseOrders(String tableNumber) {
    final now = DateTime.now();
    final demoEntries = [
      ('cust-ahmad', OrderStatus.pending, 32),
      ('cust-salma', OrderStatus.pending, 30),
      ('cust-ameni', OrderStatus.pending, 28),
      ('cust-karim', OrderStatus.confirmed, 24),
      ('cust-lina', OrderStatus.confirmed, 22),
      ('cust-adam', OrderStatus.confirmed, 20),
      ('cust-youssef', OrderStatus.preparing, 16),
      ('cust-heba', OrderStatus.preparing, 14),
      ('cust-farah', OrderStatus.preparing, 12),
      ('cust-bassem', OrderStatus.ready, 10),
      ('cust-rania', OrderStatus.ready, 8),
      ('cust-omar', OrderStatus.ready, 6),
      ('cust-nour', OrderStatus.paid, 4),
      ('cust-ziad', OrderStatus.paid, 2),
      ('cust-dalia', OrderStatus.cancelled, 18),
    ];

    return demoEntries
        .map(
          (entry) => _buildDemoOrder(
            tableNumber: tableNumber,
            customerKey: entry.$1,
            status: entry.$2,
            createdAt: now.subtract(Duration(minutes: entry.$3)),
          ),
        )
        .toList();
  }

  Order _buildDemoOrder({
    required String tableNumber,
    required String customerKey,
    required OrderStatus status,
    required DateTime createdAt,
  }) {
    final items = _demoItemsFor(customerKey, tableNumber, status);
    final subtotal =
        items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);

    return Order(
      id: 'order_${tableNumber}_${customerKey}_${status.name}',
      tableNumber: tableNumber,
      items: items,
      subtotal: subtotal,
      discount: 0,
      tip: 0,
      tax: 0,
      total: double.parse((subtotal).toStringAsFixed(1)),
      status: status,
      createdAt: createdAt,
      notes: 'Serve me the order after half hour',
    );
  }

  List<POSItem> _demoItemsFor(
    String customerKey,
    String tableNumber,
    OrderStatus status,
  ) {
    return [
      POSItem(
        id: '${tableNumber}_${customerKey}_main',
        name: 'Pizza 4 saisons',
        price: 32.5,
        quantity: 1,
        extras: const ['Egg', 'Add cheese'],
        notes: '',
      ),
      POSItem(
        id: '${tableNumber}_${customerKey}_side',
        name: 'Omelette thon',
        price: 23.0,
        quantity: 1,
        extras:
            status == OrderStatus.preparing ? const ['Extra cheese'] : const [],
        notes: '',
      ),
      POSItem(
        id: '${tableNumber}_${customerKey}_drink',
        name: 'Coca cola',
        price: 8.0,
        quantity: 1,
        extras: const [],
        notes: '',
      ),
    ];
  }

  List<Order> _createMixedTestOrders(String tableNumber, bool guaranteePaid) {
    final random = Random();
    final orderCount = 3;
    final orders = <Order>[];

    for (int i = 0; i < orderCount; i++) {
      final items = <POSItem>[];
      final itemCount = 2;

      final itemNames = [
        'Plat fruit de mer',
        'Coca cola',
        'Café',
        'Pizza Margherita',
      ];
      final itemPrices = [195.0, 5.0, 8.0, 35.0];

      for (int j = 0; j < itemCount; j++) {
        final itemIndex = (i * itemCount + j) % itemNames.length;
        items.add(POSItem(
          id: 'item_${tableNumber}_order${i}_item$j',
          name: itemNames[itemIndex],
          price: itemPrices[itemIndex],
          quantity: 1,
          extras: [],
        ));
      }

      final subtotal =
          items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);
      final total = subtotal * 1.1;

      final statusCycle = [
        OrderStatus.pending,
        OrderStatus.confirmed,
        OrderStatus.preparing,
        OrderStatus.ready,
        OrderStatus.paid,
        OrderStatus.cancelled,
      ];

      OrderStatus status = statusCycle[i % statusCycle.length];
      if (guaranteePaid && i == 0) {
        status = OrderStatus.paid;
      }

      orders.add(Order(
        id: 'order_${tableNumber}_cycle_$i',
        tableNumber: tableNumber,
        items: items,
        subtotal: subtotal,
        total: total,
        status: status,
        createdAt:
            DateTime.now().subtract(Duration(minutes: random.nextInt(120))),
      ));

      print(
          'DEBUG: Created order ${orders.last.id} for $tableNumber with status: ${orders.last.status}');
    }

    final paidCount = orders.where((o) => o.status == OrderStatus.paid).length;
    print(
        'DEBUG: Table $tableNumber has $paidCount paid orders out of ${orders.length}');
    return orders;
  }

  List<Order> _createTestOrders(String tableNumber, bool isPaid) {
    final random = Random();
    final orderCount = random.nextInt(3) + 1;
    final orders = <Order>[];

    for (int i = 0; i < orderCount; i++) {
      final items = <POSItem>[];
      final itemCount = random.nextInt(3) + 1;

      for (int j = 0; j < itemCount; j++) {
        final itemNames = [
          'Plat fruit de mer',
          'Coca cola',
          'Café',
          'Pizza Margherita',
          'Salade César',
          'Burger Classique',
        ];
        final itemPrices = [195.0, 5.0, 8.0, 35.0, 25.0, 45.0];

        final itemIndex = random.nextInt(itemNames.length);
        items.add(POSItem(
          id: 'item_${tableNumber}_order${i}_item$j',
          name: itemNames[itemIndex],
          price: itemPrices[itemIndex],
          quantity: random.nextInt(2) + 1,
          extras: random.nextBool() ? ['Add cheese'] : [],
        ));
      }

      final subtotal =
          items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);
      final total = subtotal * 1.1;

      orders.add(Order(
        id: 'order_${tableNumber}_$i',
        tableNumber: tableNumber,
        items: items,
        subtotal: subtotal,
        total: total,
        status: isPaid ? OrderStatus.paid : OrderStatus.confirmed,
        createdAt: DateTime.now().subtract(Duration(hours: random.nextInt(5))),
      ));
    }

    return orders;
  }

  void _onSelectTable(
    SelectTable event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;

    final newSelectedTable = currentState.selectedTable == event.tableNumber
        ? null
        : event.tableNumber;

    emit(currentState.copyWith(
      selectedTable: () => newSelectedTable,
      clearSelectedTable: newSelectedTable == null,
    ));
  }

  void _onDeselectTable(
    DeselectTable event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    emit(currentState.copyWith(clearSelectedTable: true));
  }

  void _onUpdateTableStatus(
    UpdateTableStatus event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final table = currentState.tables[event.tableNumber];

    if (table == null) return;

    final updatedTable = table.copyWith(status: event.status);
    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.tableNumber] = updatedTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onAddTableOrder(
    AddTableOrder event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final table = currentState.tables[event.tableNumber];

    if (table == null) return;

    final updatedOrders = [...table.orders, event.order];
    final updatedTable = table.copyWith(
      orders: updatedOrders,
      status: TableStatus.occupied,
      orderCount: updatedOrders.length,
      total: updatedOrders.fold<double>(0.0, (sum, order) => sum + order.total),
    );

    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.tableNumber] = updatedTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onTransferTableToTable(
    TransferTableToTable event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final sourceTable = currentState.tables[event.sourceTable];
    final destinationTable = currentState.tables[event.destinationTable];

    if (sourceTable == null || destinationTable == null) return;

    final updatedDestOrders = [
      ...destinationTable.orders,
      ...sourceTable.orders
    ];
    final updatedDestTable = destinationTable.copyWith(
      orders: updatedDestOrders,
      status: destinationTable.status == TableStatus.empty
          ? TableStatus.occupied
          : destinationTable.status,
      orderCount: updatedDestOrders.length,
      total: updatedDestOrders.fold<double>(
          0.0, (sum, order) => sum + order.total),
      guestCount: sourceTable.guestCount ?? destinationTable.guestCount,
      occupiedAt: destinationTable.occupiedAt ??
          sourceTable.occupiedAt ??
          DateTime.now(),
    );

    final updatedSourceTable = sourceTable.copyWith(
      orders: [],
      status: TableStatus.empty,
      orderCount: 0,
      total: null,
      guestCount: null,
      occupiedAt: null,
    );

    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.sourceTable] = updatedSourceTable
      ..[event.destinationTable] = updatedDestTable;

    final newSelectedTable = currentState.selectedTable == event.sourceTable
        ? event.destinationTable
        : currentState.selectedTable;

    emit(currentState.copyWith(
      tables: updatedTables,
      selectedTable: () => newSelectedTable,
    ));
  }

  void _onTransferCustomersToTable(
    TransferCustomersToTable event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final sourceTable = currentState.tables[event.sourceTable];
    final destinationTable = currentState.tables[event.destinationTable];

    if (sourceTable == null || destinationTable == null) return;

    final ordersToTransfer = sourceTable.orders.where((order) {
      return event.customerIds.contains(order.id);
    }).toList();

    if (ordersToTransfer.isEmpty) return;

    final remainingOrders = sourceTable.orders
        .where((order) => !event.customerIds.contains(order.id))
        .toList();

    final updatedDestOrders = [...destinationTable.orders, ...ordersToTransfer];
    final updatedDestTable = destinationTable.copyWith(
      orders: updatedDestOrders,
      status: destinationTable.status == TableStatus.empty
          ? TableStatus.occupied
          : destinationTable.status,
      orderCount: updatedDestOrders.length,
      total: updatedDestOrders.fold<double>(
          0.0, (sum, order) => sum + order.total),
    );

    final updatedSourceTable = sourceTable.copyWith(
      orders: remainingOrders,
      status: remainingOrders.isEmpty ? TableStatus.empty : sourceTable.status,
      orderCount: remainingOrders.length,
      total: remainingOrders.isEmpty
          ? null
          : remainingOrders.fold<double>(
              0.0, (sum, order) => sum + order.total),
    );

    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.sourceTable] = updatedSourceTable
      ..[event.destinationTable] = updatedDestTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onUpdateTableOrders(
    UpdateTableOrders event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final table = currentState.tables[event.tableNumber];

    if (table == null) return;

    final updatedTable = table.copyWith(
      orders: event.orders,
      orderCount: event.orders.length,
      total: event.orders.isEmpty
          ? null
          : event.orders.fold<double>(0.0, (sum, order) => sum + order.total),
    );

    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.tableNumber] = updatedTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onRequestAssist(
    RequestAssist event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final table = currentState.tables[event.tableNumber];

    if (table == null) return;

    final updatedTable = table.copyWith(hasAssistRequest: true);
    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.tableNumber] = updatedTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onClearAssistRequest(
    ClearAssistRequest event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;

    final currentState = state as TableActive;
    final table = currentState.tables[event.tableNumber];

    if (table == null) return;

    final updatedTable = table.copyWith(hasAssistRequest: false);
    final updatedTables = Map<String, PosTable>.from(currentState.tables)
      ..[event.tableNumber] = updatedTable;

    emit(currentState.copyWith(tables: updatedTables));
  }

  void _onRefreshTables(
    RefreshTables event,
    Emitter<TableState> emit,
  ) {
    add(const InitializeTables());
  }

  void _onFilterTablesByZone(
    FilterTablesByZone event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;
    final currentState = state as TableActive;
    emit(currentState.copyWith(selectedZones: event.selectedZones));
  }

  void _onFilterTablesByStatus(
    FilterTablesByStatus event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;
    final currentState = state as TableActive;
    emit(currentState.copyWith(selectedStatuses: event.selectedStatuses));
  }

  void _onClearFilters(
    ClearFilters event,
    Emitter<TableState> emit,
  ) {
    if (state is! TableActive) return;
    final currentState = state as TableActive;
    emit(currentState.copyWith(
      selectedZones: const [],
      selectedStatuses: const [],
    ));
  }
}
