import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.event,
    required super.title,
    required super.message,
    required super.context,
    required super.isRead,
    super.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'] as Map)
        : <String, dynamic>{};
    return NotificationModel(
      id: json['id']?.toString() ?? '',
      event: data['event']?.toString() ?? '',
      title: data['title']?.toString() ?? 'إشعار جديد',
      message: data['message']?.toString() ?? '',
      context: data['context'] is Map
          ? Map<String, dynamic>.from(data['context'] as Map)
          : const {},
      isRead: json['read_at'] != null,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? ''),
    );
  }
}
