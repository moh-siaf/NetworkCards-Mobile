import '../../domain/entities/purchased_card_entity.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._remote);
  final OrderRemoteDataSource _remote;
  @override
  Future<OrderEntity> create({required int packageId, required int quantity}) => _remote.create(packageId: packageId, quantity: quantity);
  @override
  Future<List<OrderEntity>> getOrders() => _remote.getOrders();
  @override
  Future<OrderEntity> getOrder(int id) => _remote.getOrder(id);
  @override
  Future<void> cancelOrder(int orderId) => _remote.cancelOrder(orderId);
  @override
  Future<List<OrderCardGroupEntity>> getPurchasedCards(int orderId) => _remote.getPurchasedCards(orderId);
  @override
  Future<Map<String, dynamic>> getCustomerWallet() => _remote.getCustomerWallet();
  @override
  Future<PaymentEntity> payWithWallet({required int orderId, required String idempotencyKey}) => _remote.payWithWallet(orderId: orderId, idempotencyKey: idempotencyKey);
  @override
  Future<PaymentEntity> initiatePayment({required int orderId, required String idempotencyKey, required String provider}) => _remote.initiatePayment(orderId: orderId, idempotencyKey: idempotencyKey, provider: provider);
  @override
  Future<PaymentEntity> completeMockPayment({required int orderId, required int paymentId, required String result}) => _remote.completeMockPayment(orderId: orderId, paymentId: paymentId, result: result);
}
