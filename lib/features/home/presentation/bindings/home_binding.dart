import 'package:get/get.dart';

import '../../../catalog/presentation/bindings/catalog_binding.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
    CatalogBinding().dependencies();
  }
}
