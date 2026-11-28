import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../../auth/presentation/services/session_service.dart';
import '../../data/datasources/profile_remote_data_source.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override void dependencies() {
    final remote = ProfileRemoteDataSource(Get.find<ApiClient>().dio);
    Get.lazyPut(() => ProfileController(ProfileRepositoryImpl(remote), Get.find<SessionService>()));
  }
}
