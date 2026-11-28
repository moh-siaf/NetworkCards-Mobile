class PaymentEntity {
  const PaymentEntity({required this.id, required this.provider, required this.status, required this.amount, required this.currency});
  final int id;
  final String provider;
  final String status;
  final int amount;
  final String currency;
}
