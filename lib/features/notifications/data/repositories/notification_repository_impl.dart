import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_data_source.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._remote);
  final NotificationRemoteDataSource _remote;

  @override
  int get unreadCount => _remote.unreadCount;

  @override
  Future<List<NotificationEntity>> notifications() => _remote.notifications();
  @override
  Future<void> markRead(String id) => _remote.markRead(id);
  @override
  Future<void> markAllRead() => _remote.markAllRead();
}
