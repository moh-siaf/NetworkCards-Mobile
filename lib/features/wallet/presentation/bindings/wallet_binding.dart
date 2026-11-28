import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/wallet_remote_data_source.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../controllers/wallet_controller.dart';

class WalletBinding extends Bindings {
  @override void dependencies() {
    Get.lazyPut(() => WalletRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut<WalletRepository>(() => WalletRepositoryImpl(Get.find<WalletRemoteDataSource>()));
    Get.lazyPut(() => WalletController(Get.find<WalletRepository>()));
  }
}
