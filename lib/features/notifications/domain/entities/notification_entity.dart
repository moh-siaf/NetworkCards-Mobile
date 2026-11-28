class NotificationEntity {
  const NotificationEntity({
    required this.id,
    required this.event,
    required this.title,
    required this.message,
    required this.context,
    required this.isRead,
    this.createdAt,
  });

  final String id;
  final String event;
  final String title;
  final String message;
  final Map<String, dynamic> context;
  final bool isRead;
  final DateTime? createdAt;
}
