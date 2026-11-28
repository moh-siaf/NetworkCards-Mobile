import '../../domain/entities/network_entity.dart';
import '../../domain/entities/package_entity.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_remote_data_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._remote);

  final CatalogRemoteDataSource _remote;

  @override
  Future<List<NetworkEntity>> getNetworks({int page = 1}) =>
      _remote.getNetworks(page: page);

  @override
  Future<List<PackageEntity>> getPackages(int networkId, {int page = 1}) =>
      _remote.getPackages(networkId, page: page);
}
