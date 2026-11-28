import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/shared/widgets/app_state_message.dart';
import '../controllers/orders_controller.dart';
import '../widgets/order_list_tile.dart';

class OrdersPage extends GetView<OrdersController> {
  const OrdersPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('طلباتي')),
    body: Obx(() {
      if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
      if (controller.errorMessage.value != null) return AppStateMessage(message: controller.errorMessage.value!, icon: Icons.error_outline, onRetry: controller.load);
      if (controller.orders.isEmpty) return const AppStateMessage(message: 'لا توجد طلبات حتى الآن.', icon: Icons.receipt_long_outlined);
      return RefreshIndicator(onRefresh: controller.load, child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(child: Padding(padding: const EdgeInsets.all(18), child: Row(children: [
            Icon(Icons.shopping_bag_outlined, color: Theme.of(context).colorScheme.onSurfaceVariant, size: 30), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('كل مشترياتك في مكان واحد', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)), const SizedBox(height: 4), Text('${controller.orders.length} طلب', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant))]))
          ]))),
          const SizedBox(height: 16),
          ...controller.orders.map((order) => Padding(padding: const EdgeInsets.only(bottom: 12), child: OrderListTile(order: order, onTap: () async { await Get.toNamed(AppRoutes.orderDetails, arguments: order.id); await controller.load(); }))),
        ],
      ));
    }),
  );
}
