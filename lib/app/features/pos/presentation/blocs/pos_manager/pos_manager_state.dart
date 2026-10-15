import 'package:equatable/equatable.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';

abstract class POSManagerState extends Equatable {
  const POSManagerState();

  @override
  List<Object?> get props => [];
}

class POSManagerInitial extends POSManagerState {}

// lib/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart
class POSManagerActive extends POSManagerState {
  final String mode;
  final String? selectedTableForPayment;
  final List<OrderItem> refundItems;
  final String refundReason;
  final int currentPage;
  final String? selectedQuickAction;
  final int selectedTableScreenPageIndex;

  const POSManagerActive({
    this.mode = 'select',
    this.selectedTableForPayment,
    this.refundItems = const [],
    this.refundReason = '',
    this.currentPage = 0,
    this.selectedQuickAction,
    this.selectedTableScreenPageIndex = 0,
  });

  POSManagerActive copyWith({
    String? mode,
    String? selectedTableForPayment,
    List<OrderItem>? refundItems,
    String? refundReason,
    int? currentPage,
    String? selectedQuickAction,
    bool clearQuickAction = false,
    int? selectedTableScreenPageIndex,
  }) {
    return POSManagerActive(
      mode: mode ?? this.mode,
      selectedTableForPayment:
          selectedTableForPayment ?? this.selectedTableForPayment,
      refundItems: refundItems ?? this.refundItems,
      refundReason: refundReason ?? this.refundReason,
      currentPage: currentPage ?? this.currentPage,
      selectedQuickAction: clearQuickAction
          ? null
          : (selectedQuickAction ?? this.selectedQuickAction),
      selectedTableScreenPageIndex:
          selectedTableScreenPageIndex ?? this.selectedTableScreenPageIndex,
    );
  }

  @override
  List<Object?> get props => [
        mode,
        selectedTableForPayment,
        refundItems,
        refundReason,
        currentPage,
        selectedQuickAction,
        selectedTableScreenPageIndex,
      ];
}
