import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/order_details_controller.dart';
import '../../../../app/routes/app_routes.dart';

class OrderDetailsPage extends GetView<OrderDetailsController> {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.arguments as int;
    WidgetsBinding.instance.addPostFrameCallback((_) { if (controller.order.value == null && !controller.isLoading.value) controller.load(id); });
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الطلب')),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        final order = controller.order.value;
        if (controller.errorMessage.value != null) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Text(controller.errorMessage.value!, textAlign: TextAlign.center), TextButton.icon(onPressed: () => controller.load(id), icon: const Icon(Icons.refresh), label: const Text('إعادة المحاولة'))])));
        if (order == null) return const SizedBox.shrink();
        return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 28), children: [
          _OrderHeader(number: order.number, status: order.status, total: order.total, currency: order.currency),
          const SizedBox(height: 18),
          _SectionTitle(title: 'ملخص الطلب', icon: Icons.receipt_long_outlined),
          const SizedBox(height: 10),
          ...order.items.map((item) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.packageName, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(item.networkName, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            const Divider(height: 22),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('الكمية: ${item.quantity}'), Text('${item.unitPrice} × ${item.quantity}')]),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('الإجمالي'), Text('${item.totalPrice} ${order.currency}', style: const TextStyle(fontWeight: FontWeight.bold))]),
          ])))),
          if (order.expiresAt != null && order.status == 'pending') ...[
            const SizedBox(height: 12),
            _Notice(text: 'ينتهي حجز الكروت: ${order.expiresAt!.toLocal()}', icon: Icons.timer_outlined),
          ],
          if (order.status == 'paid') ...[
            const SizedBox(height: 20),
            _SectionTitle(title: 'الكروت المشتراة', icon: Icons.confirmation_number_outlined),
            const SizedBox(height: 10),
            Obx(() {
              if (controller.isLoadingCards.value) return const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()));
              if (controller.cardsError.value != null) return _Notice(text: controller.cardsError.value!, icon: Icons.error_outline, action: IconButton(onPressed: () => controller.loadCards(order.id), icon: const Icon(Icons.refresh)));
              if (controller.cardGroups.isEmpty) return const _Notice(text: 'لا توجد كروت معروضة لهذا الطلب.', icon: Icons.info_outline);
              return Column(children: controller.cardGroups.map((group) => Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(group.packageName, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                Text(group.networkName, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 8),
                ...group.cards.map((card) => Container(margin: const EdgeInsets.only(top: 7), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12)), child: Row(children: [Expanded(child: SelectableText(card.code, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1))), IconButton(tooltip: 'نسخ الكود', icon: const Icon(Icons.copy_rounded), onPressed: () { Clipboard.setData(ClipboardData(text: card.code)); Get.snackbar('تم النسخ', 'تم نسخ كود الكرت.'); })]))),
              ])))).toList());
            }),
          ],
          if (order.status == 'pending') ...[
            const SizedBox(height: 20),
            FilledButton.icon(onPressed: () => Get.toNamed(AppRoutes.checkout, arguments: {'orderId': order.id}), icon: const Icon(Icons.payment_rounded), label: const Text('متابعة إلى الدفع')),
            const SizedBox(height: 8),
            Obx(() => OutlinedButton.icon(
              onPressed: controller.isCancelling.value ? null : () => Get.dialog(AlertDialog(title: const Text('إلغاء الطلب'), content: const Text('هل تريد إلغاء هذا الطلب؟ ستعود الكروت المحجوزة إلى المخزون.'), actions: [TextButton(onPressed: Get.back, child: const Text('رجوع')), FilledButton(onPressed: () { Get.back(); controller.cancelOrder(order.id); }, child: const Text('تأكيد الإلغاء'))])),
              icon: controller.isCancelling.value ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.cancel_outlined), label: const Text('إلغاء الطلب'),
            )),
          ],
        ]);
      }),
    );
  }
}

class _OrderHeader extends StatelessWidget {
  const _OrderHeader({required this.number, required this.status, required this.total, required this.currency});
  final String number, status, currency; final int total;
  @override Widget build(BuildContext context) {
    return Card(child: Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('طلب رقم $number', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)), Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(30)), child: Text(_status(status), style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontWeight: FontWeight.bold)))]),
      const SizedBox(height: 18), Text('إجمالي المبلغ', style: Theme.of(context).textTheme.bodyMedium), const SizedBox(height: 4), Text('$total $currency', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
    ])));
  }
  String _status(String value) => switch (value) { 'pending' => 'بانتظار الدفع', 'paid' => 'مدفوع', 'cancelled' => 'ملغي', 'expired' => 'منتهي', _ => value };
}

class _SectionTitle extends StatelessWidget { const _SectionTitle({required this.title, required this.icon}); final String title; final IconData icon; @override Widget build(BuildContext context) => Row(children: [Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant), const SizedBox(width: 8), Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))]); }
class _Notice extends StatelessWidget { const _Notice({required this.text, required this.icon, this.action}); final String text; final IconData icon; final Widget? action; @override Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(icon), title: Text(text), trailing: action)); }
