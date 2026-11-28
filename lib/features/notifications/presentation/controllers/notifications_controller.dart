import 'package:get/get.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';

class NotificationsController extends GetxController {
  NotificationsController(this._repository);
  final NotificationRepository _repository;

  final notifications = <NotificationEntity>[].obs;
  final loading = false.obs;
  final error = RxnString();
  final unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      notifications.assignAll(await _repository.notifications());
      unreadCount.value = _repository.unreadCount;
    } catch (_) {
      error.value = 'تعذر تحميل الإشعارات. تحقق من الاتصال وحاول مجدداً.';
    } finally {
      loading.value = false;
    }
  }

  Future<void> markRead(NotificationEntity item) async {
    if (item.isRead) return;
    try {
      await _repository.markRead(item.id);
      final index = notifications.indexWhere((value) => value.id == item.id);
      if (index >= 0) {
        final old = notifications[index];
        notifications[index] = NotificationEntity(
          id: old.id,
          event: old.event,
          title: old.title,
          message: old.message,
          context: old.context,
          isRead: true,
          createdAt: old.createdAt,
        );
        unreadCount.value = (unreadCount.value - 1).clamp(0, 1 << 30).toInt();
      }
    } catch (_) {
      Get.snackbar('تعذر التحديث', 'لم نتمكن من تحديد الإشعار كمقروء.');
    }
  }

  Future<void> markAllRead() async {
    if (unreadCount.value == 0) return;
    try {
      await _repository.markAllRead();
      notifications.assignAll(notifications.map((item) => NotificationEntity(
        id: item.id,
        event: item.event,
        title: item.title,
        message: item.message,
        context: item.context,
        isRead: true,
        createdAt: item.createdAt,
      )));
      unreadCount.value = 0;
    } catch (_) {
      Get.snackbar('تعذر التحديث', 'لم نتمكن من تحديث الإشعارات.');
    }
  }
}
