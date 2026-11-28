import 'package:get/get.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/notification_remote_data_source.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../domain/repositories/notification_repository.dart';
import '../controllers/notifications_controller.dart';

class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationRemoteDataSource(Get.find<ApiClient>()));
    Get.lazyPut<NotificationRepository>(() => NotificationRepositoryImpl(Get.find<NotificationRemoteDataSource>()));
    Get.lazyPut(() => NotificationsController(Get.find<NotificationRepository>()));
  }
}
