import '../entities/purchased_card_entity.dart';
import '../entities/order_entity.dart';
import '../entities/payment_entity.dart';

abstract interface class OrderRepository {
  Future<OrderEntity> create({required int packageId, required int quantity});
  Future<List<OrderEntity>> getOrders();
  Future<OrderEntity> getOrder(int id);
  Future<void> cancelOrder(int orderId);
  Future<List<OrderCardGroupEntity>> getPurchasedCards(int orderId);
  Future<Map<String, dynamic>> getCustomerWallet();
  Future<PaymentEntity> payWithWallet({required int orderId, required String idempotencyKey});
  Future<PaymentEntity> initiatePayment({required int orderId, required String idempotencyKey, required String provider});
  Future<PaymentEntity> completeMockPayment({required int orderId, required int paymentId, required String result});
}
