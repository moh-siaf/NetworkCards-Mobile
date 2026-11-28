import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/verify_email.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/reset_password.dart';
import '../controllers/auth_flow_controller.dart';
import '../services/session_service.dart';

class AuthFlowBinding extends Bindings {
  @override void dependencies() {
    if (!Get.isRegistered<AuthRemoteDataSource>()) Get.lazyPut(() => AuthRemoteDataSource(Get.find<ApiClient>().dio));
    if (!Get.isRegistered<AuthRepository>()) Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(Get.find()));
    Get.lazyPut(() => Register(Get.find()));
    Get.lazyPut(() => VerifyEmail(Get.find()));
    Get.lazyPut(() => RequestPasswordReset(Get.find()));
    Get.lazyPut(() => ResetPassword(Get.find()));
    Get.lazyPut(() => AuthFlowController(Get.find(), Get.find(), Get.find(), Get.find(), Get.find<SessionService>()));
  }
}
