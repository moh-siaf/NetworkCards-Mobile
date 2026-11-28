class OrderEntity {
  const OrderEntity({required this.id, required this.number, required this.total, required this.currency, required this.status, this.expiresAt, this.paidAt, this.items = const []});

  final int id;
  final String number;
  final int total;
  final String currency;
  final String status;
  final DateTime? expiresAt;
  final DateTime? paidAt;
  final List<OrderItemEntity> items;
}

class OrderItemEntity {
  const OrderItemEntity({required this.networkName, required this.packageName, required this.quantity, required this.unitPrice, required this.totalPrice});
  final String networkName;
  final String packageName;
  final int quantity;
  final int unitPrice;
  final int totalPrice;
}
