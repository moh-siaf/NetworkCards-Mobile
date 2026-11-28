import 'package:get/get.dart';

import '../../domain/entities/network_entity.dart';
import '../../domain/entities/package_entity.dart';
import '../../domain/repositories/catalog_repository.dart';

class CatalogController extends GetxController {
  CatalogController(this._repository);

  final CatalogRepository _repository;
  final networks = <NetworkEntity>[].obs;
  final packages = <PackageEntity>[].obs;
  final isLoading = false.obs;
  final isLoadingPackages = false.obs;
  final errorMessage = RxnString();
  final packageErrorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadNetworks();
  }

  Future<void> loadNetworks() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      networks.assignAll(await _repository.getNetworks());
    } catch (_) {
      errorMessage.value = 'تعذر تحميل الشبكات. تحقق من الاتصال بالخادم.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadPackages(int networkId) async {
    isLoadingPackages.value = true;
    packageErrorMessage.value = null;
    packages.clear();
    try {
      packages.assignAll(await _repository.getPackages(networkId));
    } catch (_) {
      packageErrorMessage.value = 'تعذر تحميل الباقات حالياً.';
    } finally {
      isLoadingPackages.value = false;
    }
  }
}
