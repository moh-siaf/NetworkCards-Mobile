import 'package:get/get.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/order_remote_data_source.dart';
import '../../data/repositories/order_repository_impl.dart';
import '../../domain/repositories/order_repository.dart';
import '../controllers/purchase_controller.dart';

class PurchaseBinding extends Bindings {
  @override
  void dependencies() {
    final remote = OrderRemoteDataSource(Get.find<ApiClient>().dio);
    Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(remote));
    Get.lazyPut<PurchaseController>(() => PurchaseController(Get.find<OrderRepository>()));
  }
}
