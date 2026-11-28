import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/order_remote_data_source.dart';
import '../../data/repositories/order_repository_impl.dart';
import '../../domain/repositories/order_repository.dart';
import '../controllers/order_details_controller.dart';

class OrderDetailsBinding extends Bindings {
  @override
  void dependencies() {
    final remote = OrderRemoteDataSource(Get.find<ApiClient>().dio);
    Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(remote));
    Get.lazyPut<OrderDetailsController>(() => OrderDetailsController(Get.find<OrderRepository>()));
  }
}
