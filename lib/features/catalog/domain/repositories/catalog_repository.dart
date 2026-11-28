import '../entities/network_entity.dart';
import '../entities/package_entity.dart';

abstract interface class CatalogRepository {
  Future<List<NetworkEntity>> getNetworks({int page = 1});
  Future<List<PackageEntity>> getPackages(int networkId, {int page = 1});
}
