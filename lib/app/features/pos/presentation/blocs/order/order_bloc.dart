import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/data/sample_catalogue_menu.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<InitializeOrderSession>(_onInitializeOrderSession);
    on<LoadCatalogueMenu>(_onLoadCatalogueMenu);
    on<SelectCategory>(_onSelectCategory);
    on<SelectMenuItem>(_onSelectMenuItem);
    on<AddItemToOrder>(_onAddItemToOrder);
    on<RemoveItemFromOrder>(_onRemoveItemFromOrder);
    on<UpdateOrderItem>(_onUpdateOrderItem);
    on<ConfirmOrder>(_onConfirmOrder);
    on<CancelOrder>(_onCancelOrder);
    on<ClearOrder>(_onClearOrder);
  }

  void _onInitializeOrderSession(
    InitializeOrderSession event,
    Emitter<OrderState> emit,
  ) {
    emit(OrderActive(
      tableNumber: event.tableNumber,
      items: {},
      catalogue: null,
      selectedCategory: null,
      currentMenuItems: [],
      selectedMenuItem: null,
    ));
  }

  void _onLoadCatalogueMenu(
    LoadCatalogueMenu event,
    Emitter<OrderState> emit,
  ) {
    OrderActive currentState;

    if (state is! OrderActive) {
      currentState = OrderActive(
        tableNumber: null,
        items: {},
        catalogue: null,
        selectedCategory: null,
        currentMenuItems: [],
        selectedMenuItem: null,
      );
      emit(currentState);
    } else {
      currentState = state as OrderActive;
    }

    emit(OrderLoading());

    try {
      final catalogue = bnrCat;

      String? initialCategory;
      List<MenuItem> initialMenuItems = [];

      if (catalogue.categories.isNotEmpty) {
        initialCategory = catalogue.categories.keys.first;
        final category = catalogue.categories[initialCategory];
        if (category != null) {
          initialMenuItems = category.getItems(catalogue.items);
        }
      }

      emit(currentState.copyWith(
        catalogue: catalogue,
        selectedCategory: initialCategory,
        currentMenuItems: initialMenuItems,
      ));
    } catch (e) {
      emit(OrderError('Failed to load catalogue: $e'));
      emit(currentState);
    }
  }

  void _onSelectCategory(
    SelectCategory event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    if (currentState.catalogue == null) return;

    final category = currentState.catalogue!.categories[event.categoryId];
    if (category == null) return;

    final items = category.getItems(currentState.catalogue!.items);

    emit(currentState.copyWith(
      selectedCategory: event.categoryId,
      currentMenuItems: items,
      selectedMenuItem: null,
    ));
  }

  void _onSelectMenuItem(
    SelectMenuItem event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    emit(currentState.copyWith(
      selectedMenuItem: event.itemId,
    ));
  }

  void _onAddItemToOrder(
    AddItemToOrder event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    final updatedItems = Map<String, OrderItem>.from(currentState.items);

    final existingItem = updatedItems[event.item.id];
    if (existingItem != null) {
      updatedItems[event.item.id] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
    } else {
      updatedItems[event.item.id] = event.item;
    }

    emit(currentState.copyWith(items: updatedItems));
  }

  void _onRemoveItemFromOrder(
    RemoveItemFromOrder event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    final updatedItems = Map<String, OrderItem>.from(currentState.items);
    updatedItems.remove(event.itemId);

    emit(currentState.copyWith(items: updatedItems));
  }

  void _onUpdateOrderItem(
    UpdateOrderItem event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    final updatedItems = Map<String, OrderItem>.from(currentState.items);
    updatedItems[event.itemId] = event.updatedItem;

    emit(currentState.copyWith(items: updatedItems));
  }

  void _onConfirmOrder(
    ConfirmOrder event,
    Emitter<OrderState> emit,
  ) {
    if (state is! OrderActive) return;

    final currentState = state as OrderActive;
    emit(OrderConfirmed(
      tableNumber: currentState.tableNumber,
      items: currentState.items,
    ));
  }

  void _onCancelOrder(
    CancelOrder event,
    Emitter<OrderState> emit,
  ) {
    emit(const OrderCancelled());
    emit(OrderInitial());
  }

  void _onClearOrder(
    ClearOrder event,
    Emitter<OrderState> emit,
  ) {
    emit(OrderInitial());
  }
}
