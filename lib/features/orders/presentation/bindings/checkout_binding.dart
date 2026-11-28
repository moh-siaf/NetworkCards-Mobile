import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../customer_wallet/data/datasources/customer_wallet_remote_data_source.dart';
import '../../data/datasources/order_remote_data_source.dart';
import '../../data/repositories/order_repository_impl.dart';
import '../../domain/repositories/order_repository.dart';
import '../controllers/checkout_controller.dart';

class CheckoutBinding extends Bindings {
  @override
  void dependencies() {
    final remote = OrderRemoteDataSource(Get.find<ApiClient>().dio);
    Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(remote));
    Get.lazyPut<CustomerWalletRemoteDataSource>(() => CustomerWalletRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut<CheckoutController>(() => CheckoutController(Get.find<OrderRepository>(), Get.find<CustomerWalletRemoteDataSource>()));
  }
}
