import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderActive extends OrderState {
  final String? tableNumber;
  final Map<String, OrderItem> items;
  final POSCatalogue? catalogue;
  final String? selectedCategory;
  final List<MenuItem> currentMenuItems;
  final String? selectedMenuItem;

  const OrderActive({
    this.tableNumber,
    required this.items,
    this.catalogue,
    this.selectedCategory,
    required this.currentMenuItems,
    this.selectedMenuItem,
  });

  OrderActive copyWith({
    String? tableNumber,
    Map<String, OrderItem>? items,
    POSCatalogue? catalogue,
    String? selectedCategory,
    List<MenuItem>? currentMenuItems,
    String? selectedMenuItem,
  }) {
    return OrderActive(
      tableNumber: tableNumber ?? this.tableNumber,
      items: items ?? this.items,
      catalogue: catalogue ?? this.catalogue,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      currentMenuItems: currentMenuItems ?? this.currentMenuItems,
      selectedMenuItem: selectedMenuItem ?? this.selectedMenuItem,
    );
  }

  @override
  List<Object?> get props => [
        tableNumber,
        items,
        catalogue,
        selectedCategory,
        currentMenuItems,
        selectedMenuItem,
      ];
}

class OrderConfirmed extends OrderState {
  final String? tableNumber;
  final Map<String, OrderItem> items;

  const OrderConfirmed({
    this.tableNumber,
    required this.items,
  });

  @override
  List<Object?> get props => [tableNumber, items];
}

class OrderCancelled extends OrderState {
  const OrderCancelled();
}

class OrderError extends OrderState {
  final String message;

  const OrderError(this.message);

  @override
  List<Object?> get props => [message];
}