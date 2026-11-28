import '../../domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({required super.id, required super.number, required super.total, required super.currency, required super.status, super.expiresAt, super.paidAt, super.items});

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: (json['id'] as num).toInt(),
    number: json['number'] as String? ?? '',
    total: (json['total'] as num?)?.toInt() ?? 0,
    currency: json['currency'] as String? ?? 'YER',
    status: json['status'] as String? ?? 'pending',
    expiresAt: DateTime.tryParse(json['expires_at'] as String? ?? ''),
    paidAt: DateTime.tryParse(json['paid_at'] as String? ?? ''),
    items: (json['items'] as List? ?? const []).whereType<Map<String, dynamic>>().map(OrderItemModel.fromJson).toList(),
  );
}

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({required super.networkName, required super.packageName, required super.quantity, required super.unitPrice, required super.totalPrice});
  factory OrderItemModel.fromJson(Map<String, dynamic> json) => OrderItemModel(
    networkName: json['network_name'] as String? ?? '',
    packageName: json['package_name'] as String? ?? '',
    quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    unitPrice: (json['unit_price'] as num?)?.toInt() ?? 0,
    totalPrice: (json['total_price'] as num?)?.toInt() ?? 0,
  );
}
