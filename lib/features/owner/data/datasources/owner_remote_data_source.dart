import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';

class OwnerRemoteDataSource {
  OwnerRemoteDataSource(this._client);
  final ApiClient _client;

  Future<List<Map<String, dynamic>>> networks() async => _items((await _client.dio.get('owner/networks')).data);
  Future<List<Map<String, dynamic>>> packages(int networkId) async => _items((await _client.dio.get('owner/networks/$networkId/packages')).data);
  Future<void> createNetwork(String name, String description) async {
    await _client.dio.post('owner/networks', data: {'name': name, 'description': description});
  }
  Future<void> updateNetwork(int id, String name, String description) async {
    await _client.dio.put('owner/networks/$id', data: {'name': name, 'description': description});
  }
  Future<void> deleteNetwork(int id) async {
    await _client.dio.delete('owner/networks/$id');
  }
  Future<void> createPackage(int networkId, String name, int price, String description, bool active) async {
    await _client.dio.post('owner/networks/$networkId/packages', data: {'name': name, 'price': price, 'description': description, 'currency': 'YER', 'is_active': active});
  }
  Future<void> updatePackage(int networkId, int id, String name, int price, String description, bool active) async {
    await _client.dio.put('owner/networks/$networkId/packages/$id', data: {'name': name, 'price': price, 'description': description, 'is_active': active});
  }
  Future<void> deletePackage(int networkId, int id) async {
    await _client.dio.delete('owner/networks/$networkId/packages/$id');
  }
  Future<Map<String, dynamic>> importCards(int packageId, String csvText) async {
    final multipart = MultipartFile.fromString(csvText, filename: 'cards.csv');
    final response = await _client.dio.post('owner/card-imports', data: FormData.fromMap({'package_id': packageId, 'file': multipart}));
    return Map<String, dynamic>.from(response.data['data'] as Map);
  }

  List<Map<String, dynamic>> _items(dynamic response) {
    // Laravel paginates collection endpoints as {data: {data: [...]}};
    // non-paginated endpoints may return {data: [...]}. Support both shapes.
    final payload = response is Map ? response['data'] : null;
    final rows = payload is Map ? payload['data'] : payload;
    if (rows is! List) return [];
    return rows
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }
}
