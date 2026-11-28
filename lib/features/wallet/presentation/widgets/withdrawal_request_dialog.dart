import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/wallet_controller.dart';

void showWithdrawalRequestDialog(WalletController controller) {
  final amount = TextEditingController();
  final destination = TextEditingController();
  final provider = TextEditingController(text: 'generic');
  Get.dialog(AlertDialog(
    title: const Text('طلب سحب'),
    content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(controller: amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'المبلغ')),
      TextField(controller: provider, decoration: const InputDecoration(labelText: 'مزود التحويل')),
      TextField(controller: destination, decoration: const InputDecoration(labelText: 'رقم/بيانات الاستلام')),
    ])),
    actions: [
      TextButton(onPressed: Get.back, child: const Text('إلغاء')),
      FilledButton(onPressed: () => controller.withdraw(
        amountText: amount.text,
        provider: provider.text.trim(),
        destination: destination.text,
      ), child: const Text('إرسال الطلب')),
    ],
  )).then((_) { amount.dispose(); provider.dispose(); destination.dispose(); });
}
