import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';

class WalletRemoteDataSource {
  WalletRemoteDataSource(this._client);
  final ApiClient _client;

  Future<Map<String, dynamic>> wallet() async => Map<String, dynamic>.from((await _client.dio.get('owner/wallet')).data['data'] as Map);
  Future<List<Map<String, dynamic>>> transactions() async => _list((await _client.dio.get('owner/wallet/transactions')).data);
  Future<List<Map<String, dynamic>>> withdrawals() async => _list((await _client.dio.get('owner/wallet/withdrawals')).data);
  Future<void> requestWithdrawal({required int amount, required String provider, required String destination, required String idempotencyKey}) async {
    await _client.dio.post('owner/wallet/withdrawals', data: {'amount': amount, 'provider': provider, 'destination': destination}, options: Options(headers: {'Idempotency-Key': idempotencyKey}));
  }
  List<Map<String, dynamic>> _list(dynamic response) {
    final root = response is Map ? response['data'] : null;
    final rows = root is Map ? root['data'] : root;
    if (rows is! List) return [];
    return rows.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }
}
