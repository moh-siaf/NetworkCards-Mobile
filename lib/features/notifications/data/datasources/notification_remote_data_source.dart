import '../../../../core/network/api_client.dart';
import '../models/notification_model.dart';

class NotificationRemoteDataSource {
  NotificationRemoteDataSource(this._client);
  final ApiClient _client;

  int unreadCount = 0;

  Future<List<NotificationModel>> notifications() async {
    final response = (await _client.dio.get('notifications')).data;
    final rows = response is Map ? response['data'] : null;
    final meta = response is Map && response['meta'] is Map
        ? Map<String, dynamic>.from(response['meta'] as Map)
        : const <String, dynamic>{};
    unreadCount = (meta['unread_count'] as num?)?.toInt() ?? 0;
    if (rows is! List) return [];
    return rows
        .whereType<Map>()
        .map((row) => NotificationModel.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<void> markRead(String id) async {
    await _client.dio.patch('notifications/$id/read');
  }

  Future<void> markAllRead() async {
    await _client.dio.patch('notifications/read-all');
  }
}
