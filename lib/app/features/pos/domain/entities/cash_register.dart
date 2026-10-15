import 'package:equatable/equatable.dart';

class CashRegister extends Equatable {
  final String id;
  final String name;
  final double currentBalance;
  final String lastRecharge;
  final String lastTransfer;

  const CashRegister({
    required this.id,
    required this.name,
    required this.currentBalance,
    required this.lastRecharge,
    required this.lastTransfer,
  });

  CashRegister copyWith({
    String? id,
    String? name,
    double? currentBalance,
    String? lastRecharge,
    String? lastTransfer,
  }) {
    return CashRegister(
      id: id ?? this.id,
      name: name ?? this.name,
      currentBalance: currentBalance ?? this.currentBalance,
      lastRecharge: lastRecharge ?? this.lastRecharge,
      lastTransfer: lastTransfer ?? this.lastTransfer,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, currentBalance, lastRecharge, lastTransfer];
}
