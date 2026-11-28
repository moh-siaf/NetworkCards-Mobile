import 'package:dio/dio.dart';
import '../models/order_model.dart';
import '../models/payment_model.dart';
import '../../domain/entities/purchased_card_entity.dart';

class OrderRemoteDataSource {
  const OrderRemoteDataSource(this._dio);
  final Dio _dio;

  Future<OrderModel> create({required int packageId, required int quantity}) async {
    final response = await _dio.post<Map<String, dynamic>>('customer/orders', data: {'package_id': packageId, 'quantity': quantity});
    return _orderFromResponse(response.data);
  }

  Future<List<OrderModel>> getOrders() async {
    final response = await _dio.get<Map<String, dynamic>>('customer/orders');
    final data = response.data?['data'];
    if (data is! List) throw const FormatException('Invalid orders response');
    return data.whereType<Map<String, dynamic>>().map(OrderModel.fromJson).toList();
  }

  Future<OrderModel> getOrder(int id) async {
    final response = await _dio.get<Map<String, dynamic>>('customer/orders/$id');
    return _orderFromResponse(response.data);
  }

  Future<void> cancelOrder(int orderId) async {
    await _dio.delete<Map<String, dynamic>>('customer/orders/$orderId');
  }

  Future<List<OrderCardGroupEntity>> getPurchasedCards(int orderId) async {
    final response = await _dio.get<Map<String, dynamic>>('customer/orders/$orderId/cards');
    final data = response.data?['data'];
    if (data is! List) throw const FormatException('Invalid purchased cards response');
    return data.whereType<Map<String, dynamic>>().map((group) => OrderCardGroupEntity(
      networkName: group['network_name'] as String? ?? '',
      packageName: group['package_name'] as String? ?? '',
      cards: (group['cards'] as List? ?? const []).whereType<Map<String, dynamic>>().map((card) => PurchasedCardEntity(
        id: (card['id'] as num).toInt(), code: card['code'] as String? ?? '',
      )).toList(),
    )).toList();
  }


  Future<Map<String, dynamic>> getCustomerWallet() async {
    final response = await _dio.get<Map<String, dynamic>>('customer/wallet');
    final data = response.data?['data'];
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid customer wallet response');
    return data;
  }

  Future<PaymentModel> payWithWallet({required int orderId, required String idempotencyKey}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'customer/orders/$orderId/wallet-payment',
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    );
    final data = response.data?['data'];
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid wallet payment response');
    return PaymentModel.fromJson(data);
  }

  Future<PaymentModel> initiatePayment({required int orderId, required String idempotencyKey, required String provider}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'customer/orders/$orderId/payments',
      data: {'provider': provider},
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    );
    final data = response.data?['data'];
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid payment response');
    return PaymentModel.fromJson(data);
  }


  Future<PaymentModel> completeMockPayment({required int orderId, required int paymentId, required String result}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'customer/orders/$orderId/payments/$paymentId/mock-result',
      data: {'result': result},
    );
    final data = response.data?['data'];
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid mock payment response');
    return PaymentModel.fromJson(data);
  }

  OrderModel _orderFromResponse(Map<String, dynamic>? response) {
    final data = response?['data'];
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid order response');
    return OrderModel.fromJson(data);
  }
}
