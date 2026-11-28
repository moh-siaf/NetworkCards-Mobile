import '../../domain/entities/wallet_entity.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_remote_data_source.dart';
import '../models/wallet_model.dart';

class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this._source);
  final WalletRemoteDataSource _source;
  @override Future<WalletEntity> wallet() async => WalletModel.fromJson(await _source.wallet());
  @override Future<List<Map<String, dynamic>>> transactions() => _source.transactions();
  @override Future<List<Map<String, dynamic>>> withdrawals() => _source.withdrawals();
  @override Future<void> requestWithdrawal({required int amount, required String provider, required String destination, required String idempotencyKey}) => _source.requestWithdrawal(amount: amount, provider: provider, destination: destination, idempotencyKey: idempotencyKey);
}
