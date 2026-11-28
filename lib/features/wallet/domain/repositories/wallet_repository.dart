import '../entities/wallet_entity.dart';

abstract class WalletRepository {
  Future<WalletEntity> wallet();
  Future<List<Map<String, dynamic>>> transactions();
  Future<List<Map<String, dynamic>>> withdrawals();
  Future<void> requestWithdrawal({required int amount, required String provider, required String destination, required String idempotencyKey});
}
