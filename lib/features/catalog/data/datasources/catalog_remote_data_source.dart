import 'package:dio/dio.dart';

import '../models/network_model.dart';
import '../models/package_model.dart';

class CatalogRemoteDataSource {
  const CatalogRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<NetworkModel>> getNetworks({int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'catalog/networks',
      queryParameters: {'page': page},
    );
    final rows = response.data?['data'] as List<dynamic>? ?? const [];
    return rows
        .map((row) => NetworkModel.fromJson(row as Map<String, dynamic>))
        .toList(growable: false);
  }

  Future<List<PackageModel>> getPackages(int networkId, {int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'catalog/networks/$networkId/packages',
      queryParameters: {'page': page},
    );
    final rows = response.data?['data'] as List<dynamic>? ?? const [];
    return rows
        .map((row) => PackageModel.fromJson(row as Map<String, dynamic>))
        .toList(growable: false);
  }
}
