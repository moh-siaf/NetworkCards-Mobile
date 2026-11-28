import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/customer_wallet_remote_data_source.dart';
import '../controllers/customer_wallet_controller.dart';

class CustomerWalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CustomerWalletRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut(() => CustomerWalletController(Get.find<CustomerWalletRemoteDataSource>()));
  }
}
