import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notifications_controller.dart';
import '../../../../core/shared/widgets/app_state_message.dart';

class NotificationsPage extends GetView<NotificationsController> {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('الإشعارات'),
      actions: [
        Obx(() => TextButton(
          onPressed: controller.unreadCount.value == 0 ? null : controller.markAllRead,
          child: const Text('قراءة الكل'),
        )),
      ],
    ),
    body: Obx(() {
      if (controller.loading.value && controller.notifications.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }
      if (controller.error.value != null && controller.notifications.isEmpty) {
        return AppStateMessage(message: controller.error.value!, icon: Icons.error_outline, onRetry: controller.load);
      }
      if (controller.notifications.isEmpty) {
        return const AppStateMessage(message: 'لا توجد إشعارات حتى الآن.', icon: Icons.notifications_none);
      }
      return RefreshIndicator(
        onRefresh: controller.load,
        child: ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: controller.notifications.length,
          separatorBuilder: (_, __) => const SizedBox(height: 6),
          itemBuilder: (_, index) {
            final item = controller.notifications[index];
            return Card(
              child: ListTile(
                leading: Icon(_icon(item.event), color: item.isRead ? null : Theme.of(context).colorScheme.primary),
                title: Text(item.title, style: TextStyle(fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text('${item.message}\n${_date(item.createdAt)}'),
                ),
                isThreeLine: true,
                trailing: item.isRead ? null : const Icon(Icons.circle, size: 9),
                onTap: () => controller.markRead(item),
              ),
            );
          },
        ),
      );
    }),
  );

  IconData _icon(String event) => switch (event) {
    'payment_succeeded' => Icons.check_circle_outline,
    'sale_completed' => Icons.shopping_bag_outlined,
    'withdrawal_requested' => Icons.account_balance_wallet_outlined,
    _ => Icons.notifications_outlined,
  };

  String _date(DateTime? value) {
    if (value == null) return '';
    final date = value.toLocal();
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}  ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
