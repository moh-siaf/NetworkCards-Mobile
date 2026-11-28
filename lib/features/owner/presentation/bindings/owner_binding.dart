import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/owner_remote_data_source.dart';
import '../controllers/owner_controller.dart';

class OwnerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OwnerRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut(() => OwnerController(Get.find<OwnerRemoteDataSource>()));
  }
}
