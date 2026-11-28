import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';

class CustomerWalletRemoteDataSource {
  CustomerWalletRemoteDataSource(this._client);
  final ApiClient _client;

  Future<Map<String, dynamic>> wallet() async {
    final response = await _client.dio.get<Map<String, dynamic>>('customer/wallet');
    final data = response.data?['data'];
    if (data is! Map) throw const FormatException('Invalid customer wallet response');
    return Map<String, dynamic>.from(data);
  }

  Future<Map<String, dynamic>> mockTopUp({required int amount, required String provider, required String idempotencyKey}) async {
    final response = await _client.dio.post<Map<String, dynamic>>(
      'customer/wallet/mock-topups',
      data: {'amount': amount, 'provider': provider},
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    );
    final data = response.data?['data'];
    if (data is! Map) throw const FormatException('Invalid wallet top-up response');
    return Map<String, dynamic>.from(data);
  }

  Future<List<Map<String, dynamic>>> transactions() async {
    final response = await _client.dio.get<Map<String, dynamic>>('customer/wallet/transactions');
    final root = response.data?['data'];
    final rows = root is Map ? root['data'] : root;
    if (rows is! List) throw const FormatException('Invalid wallet transactions response');
    return rows.whereType<Map>().map((row) => Map<String, dynamic>.from(row)).toList();
  }
}
