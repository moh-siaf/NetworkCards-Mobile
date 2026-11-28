import 'package:get/get.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/catalog_remote_data_source.dart';
import '../../data/repositories/catalog_repository_impl.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../controllers/catalog_controller.dart';

class CatalogBinding extends Bindings {
  @override
  void dependencies() {
    final remote = CatalogRemoteDataSource(Get.find<ApiClient>().dio);
    Get.lazyPut<CatalogRepository>(() => CatalogRepositoryImpl(remote));
    Get.lazyPut<CatalogController>(
      () => CatalogController(Get.find<CatalogRepository>()),
    );
  }
}
