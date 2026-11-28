import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/shared/widgets/app_state_message.dart';
import '../controllers/customer_wallet_controller.dart';
import '../widgets/customer_wallet_transaction_tile.dart';
import '../widgets/customer_wallet_top_up_dialog.dart';

class CustomerWalletPage extends GetView<CustomerWalletController> {
  const CustomerWalletPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('محفظة جوالي'), actions: [
          IconButton(onPressed: controller.load, tooltip: 'تحديث', icon: const Icon(Icons.refresh)),
        ]),
        body: Obx(() {
          if (controller.isLoading.value && controller.transactions.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.error.value != null && controller.transactions.isEmpty) {
            return AppStateMessage(message: controller.error.value!, icon: Icons.error_outline, onRetry: controller.load);
          }
          return RefreshIndicator(
            onRefresh: controller.load,
            child: ListView(padding: const EdgeInsets.all(16), children: [
              Card(child: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('الرصيد المتاح'),
                const SizedBox(height: 8),
                Text('${controller.balance.value} ${controller.currency.value}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              ]))),
              const SizedBox(height: 12),
              FilledButton.icon(onPressed: controller.isTopUpProcessing.value ? null : () => showCustomerWalletTopUpDialog(context, onSubmit: (amount, provider) => controller.topUp(amount: amount, provider: provider)), icon: const Icon(Icons.add_card_rounded), label: const Text('شحن المحفظة')),
              const SizedBox(height: 20),
              Text('سجل العمليات', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              if (controller.transactions.isEmpty)
                const AppStateMessage(message: 'لا توجد عمليات مالية في محفظتك حتى الآن.', icon: Icons.receipt_long_outlined)
              else
                ...controller.transactions.map((item) => CustomerWalletTransactionTile(transaction: item, currency: controller.currency.value)),
              const SizedBox(height: 12),
              Text('الشحن هنا تجريبي باستخدام جيب وون كاش وفلوسك ومحفظة جوالي. لا يتم تنفيذ تحويل مالي حقيقي.', style: Theme.of(context).textTheme.bodySmall),
            ]),
          );
        }),
      );
}
