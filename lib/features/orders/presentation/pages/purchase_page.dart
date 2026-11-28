import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/purchase_controller.dart';

class PurchasePage extends GetView<PurchaseController> {
  const PurchasePage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    final int packageId = args['packageId'] as int;
    final String packageName = args['packageName'] as String;
    final String networkName = args['networkName'] as String? ?? 'شبكة الإنترنت';
    final int price = args['price'] as int;
    final String currency = args['currency'] as String;
    final int available = args['available'] as int;

    return Scaffold(
      appBar: AppBar(title: const Text('شراء كرت')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(networkName, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(packageName, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('سعر الكرت: $price $currency'),
          Text('المتاح: $available كرت'),
        ]))),
        const SizedBox(height: 24),
        const Text('الكمية'),
        const SizedBox(height: 8),
        Obx(() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          IconButton(onPressed: controller.quantity.value > 1 ? controller.decrease : null, icon: const Icon(Icons.remove_circle_outline)),
          Text('${controller.quantity.value}', style: Theme.of(context).textTheme.headlineSmall),
          IconButton(onPressed: controller.quantity.value < available ? () => controller.increase(available) : null, icon: const Icon(Icons.add_circle_outline)),
        ])),
        const SizedBox(height: 12),
        Obx(() => Text('الإجمالي: ${price * controller.quantity.value} $currency', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium)),
        const SizedBox(height: 24),
        Obx(() => controller.errorMessage.value == null ? const SizedBox.shrink() : Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(controller.errorMessage.value!, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.error)))),
        Obx(() => FilledButton(
          onPressed: controller.isSubmitting.value || available < 1 ? null : () => controller.submit(packageId: packageId, maximum: available, networkName: networkName),
          child: controller.isSubmitting.value ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('متابعة إلى إتمام الطلب والدفع'),
        )),
        const SizedBox(height: 8),
        Text('سيتم احتساب السعر والتحقق من المخزون في الخادم.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}
