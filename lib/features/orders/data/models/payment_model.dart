import '../../domain/entities/payment_entity.dart';

class PaymentModel extends PaymentEntity {
  const PaymentModel({required super.id, required super.provider, required super.status, required super.amount, required super.currency});
  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
    id: (json['id'] as num).toInt(),
    provider: json['provider'] as String? ?? '',
    status: json['status'] as String? ?? 'initiated',
    amount: (json['amount'] as num?)?.toInt() ?? 0,
    currency: json['currency'] as String? ?? 'YER',
  );
}
