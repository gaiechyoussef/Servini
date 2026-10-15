import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class InitializeOrderSession extends OrderEvent {
  final String? tableNumber;

  const InitializeOrderSession({this.tableNumber});

  @override
  List<Object?> get props => [tableNumber];
}

class LoadCatalogueMenu extends OrderEvent {
  const LoadCatalogueMenu();
}

class SelectCategory extends OrderEvent {
  final String categoryId;

  const SelectCategory(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class SelectMenuItem extends OrderEvent {
  final String itemId;

  const SelectMenuItem(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class AddItemToOrder extends OrderEvent {
  final OrderItem item;

  const AddItemToOrder(this.item);

  @override
  List<Object?> get props => [item];
}

class RemoveItemFromOrder extends OrderEvent {
  final String itemId;

  const RemoveItemFromOrder(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class UpdateOrderItem extends OrderEvent {
  final String itemId;
  final OrderItem updatedItem;

  const UpdateOrderItem({
    required this.itemId,
    required this.updatedItem,
  });

  @override
  List<Object?> get props => [itemId, updatedItem];
}

class ConfirmOrder extends OrderEvent {
  const ConfirmOrder();
}

class CancelOrder extends OrderEvent {
  const CancelOrder();
}

class ClearOrder extends OrderEvent {
  const ClearOrder();
}