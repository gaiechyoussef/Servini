import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String type;
  final double amount;
  final String reason;
  final String user;
  final String date;
  final bool isPositive;

  const Transaction({
    required this.type,
    required this.amount,
    required this.reason,
    required this.user,
    required this.date,
    required this.isPositive,
  });

  Transaction copyWith({
    String? type,
    double? amount,
    String? reason,
    String? user,
    String? date,
    bool? isPositive,
  }) {
    return Transaction(
      type: type ?? this.type,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      user: user ?? this.user,
      date: date ?? this.date,
      isPositive: isPositive ?? this.isPositive,
    );
  }

  @override
  List<Object?> get props => [type, amount, reason, user, date, isPositive];
}
