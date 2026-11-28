import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/checkout_controller.dart';
import '../widgets/checkout_order_summary.dart';
import '../../../customer_wallet/presentation/widgets/customer_wallet_top_up_dialog.dart';

class CheckoutPage extends GetView<CheckoutController> {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    final orderId = args['orderId'] as int;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.order.value == null && !controller.isLoading.value) controller.load(orderId);
    });

    return Scaffold(
      appBar: AppBar(title: const Text('إتمام الطلب')),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        if (controller.order.value == null) {
          return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(controller.errorMessage.value ?? 'تعذر تحميل بيانات الطلب.', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(onPressed: () => controller.load(orderId), icon: const Icon(Icons.refresh), label: const Text('إعادة المحاولة')),
          ])));
        }

        final order = controller.order.value!;
        final currencyMatches = controller.walletCurrency.value == order.currency;
        final enoughBalance = (controller.walletBalance.value ?? 0) >= order.total;
        return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 28), children: [
          CheckoutOrderSummary(order: order),
          const SizedBox(height: 22),
          Text('طريقة الدفع', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: controller.selectedPaymentProvider.value,
            decoration: const InputDecoration(labelText: 'اختر وسيلة الدفع التجريبية', prefixIcon: Icon(Icons.account_balance_wallet_outlined)),
            items: CheckoutController.demoPaymentProviders.entries.map((entry) => DropdownMenuItem(value: entry.key, child: Text(entry.value))).toList(),
            onChanged: controller.isProcessing.value || controller.isTopUpProcessing.value ? null : (value) { if (value != null) controller.selectedPaymentProvider.value = value; },
          ),
          const SizedBox(height: 10),
          Card(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
            Container(width: 48, height: 48, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)), child: Icon(Icons.account_balance_wallet_rounded, color: Theme.of(context).colorScheme.primary)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(controller.selectedPaymentProvider.value == 'jawali' ? 'محفظة جوالي' : CheckoutController.demoPaymentProviders[controller.selectedPaymentProvider.value]!, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(controller.walletBalance.value == null ? 'تعذر قراءة الرصيد' : 'رصيد محفظة جوالي: ${controller.walletBalance.value} ${controller.walletCurrency.value ?? order.currency}', style: Theme.of(context).textTheme.bodySmall),
            ])),
            Icon(Icons.verified_rounded, color: Theme.of(context).colorScheme.primary),
          ]))),
          if (!currencyMatches) _InfoBox(message: 'عملة المحفظة لا تطابق عملة الطلب.', isError: true),
          if (controller.selectedPaymentProvider.value == 'jawali' && currencyMatches && !enoughBalance) _InfoBox(message: 'رصيدك غير كافٍ. اشحن محفظة جوالي ثم ارجع لإتمام الدفع.'),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: controller.isTopUpProcessing.value ? null : () => showCustomerWalletTopUpDialog(context, onSubmit: (amount, provider) => controller.topUpWallet(amount: amount, provider: provider)),
            icon: const Icon(Icons.add_card_rounded), label: const Text('شحن محفظة جوالي'),
          ),
          const SizedBox(height: 18),
          if (order.status == 'pending')
            FilledButton.icon(
              onPressed: order.status == 'pending' && currencyMatches && !controller.isProcessing.value && !controller.isTopUpProcessing.value && (controller.selectedPaymentProvider.value != 'jawali' || enoughBalance) ? controller.payWithSelectedDemoProvider : null,
              icon: controller.isProcessing.value ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.lock_outline),
              label: Text(controller.isProcessing.value || controller.isTopUpProcessing.value ? 'جارٍ تأكيد العملية...' : 'تأكيد الدفع'),
            )
          else
            _InfoBox(message: 'حالة الطلب: ${order.status == 'paid' ? 'مدفوع' : order.status == 'cancelled' ? 'ملغي' : order.status}'),
          if (controller.errorMessage.value != null) ...[
            const SizedBox(height: 10),
            _InfoBox(message: controller.errorMessage.value!, isError: true),
            Align(alignment: Alignment.centerLeft, child: TextButton.icon(onPressed: controller.isProcessing.value ? null : () => controller.load(orderId), icon: const Icon(Icons.refresh), label: const Text('تحديث البيانات'))),
          ],
          if (controller.resultMessage.value != null)
            Padding(padding: const EdgeInsets.only(top: 12), child: Text(controller.resultMessage.value!, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.primary))),
          const SizedBox(height: 10),
          Text('وسائل الدفع المعروضة (جيب، ون كاش، كاش) تجريبية؛ عند اختيار إحداها يُضاف رصيد افتراضي بقيمة الطلب ثم يُخصم لإكمال دورة الشراء. لا يتم تنفيذ تحويل مالي حقيقي.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
        ]);
      }),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.message, this.isError = false});
  final String message; final bool isError;
  @override Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(top: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: (isError ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.primary).withValues(alpha: .08), borderRadius: BorderRadius.circular(12)), child: Text(message, style: TextStyle(color: isError ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.onSurface)));
}
