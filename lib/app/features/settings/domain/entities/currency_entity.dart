import 'package:equatable/equatable.dart';

class CurrencyEntity extends Equatable {
  final String code;
  final String rate;
  final String name;
  final bool isActive;

  const CurrencyEntity({
    required this.code,
    required this.rate,
    required this.name,
    required this.isActive,
  });

  CurrencyEntity copyWith({
    String? code,
    String? rate,
    String? name,
    bool? isActive,
  }) {
    return CurrencyEntity(
      code: code ?? this.code,
      rate: rate ?? this.rate,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [code, rate, name, isActive];

  @override
  String toString() {
    return 'CurrencyEntity(code: $code, rate: $rate, name: $name, isActive: $isActive)';
  }
}
