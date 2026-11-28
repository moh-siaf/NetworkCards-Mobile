import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> notifications();
  int get unreadCount;
  Future<void> markRead(String id);
  Future<void> markAllRead();
}
