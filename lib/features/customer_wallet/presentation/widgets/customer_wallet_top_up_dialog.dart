import 'package:flutter/material.dart';

const demoWalletProviders = <String, String>{
  'jeeb': 'جيب',
  'one_cash': 'ون كاش',
  'cash': 'كاش',
};

Future<void> showCustomerWalletTopUpDialog(
  BuildContext context, {
  required Future<bool> Function(int amount, String provider) onSubmit,
}) async {
  final amountController = TextEditingController();
  var provider = 'jeeb';
  var submitting = false;
  await showDialog<void>(context: context, builder: (dialogContext) => StatefulBuilder(
    builder: (context, setState) => AlertDialog(
      title: const Text('شحن محفظة جوالي'),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('اختر المحفظة التي ستحاكي عملية الشحن من خلالها.'),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(value: provider, decoration: const InputDecoration(labelText: 'مصدر الشحن', prefixIcon: Icon(Icons.account_balance_wallet_outlined)), items: demoWalletProviders.entries.map((entry) => DropdownMenuItem(value: entry.key, child: Text(entry.value))).toList(), onChanged: submitting ? null : (value) => setState(() => provider = value ?? provider)),
        const SizedBox(height: 12),
        TextField(controller: amountController, enabled: !submitting, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'مبلغ الشحن', suffixText: 'YER', prefixIcon: Icon(Icons.payments_outlined))),
        const SizedBox(height: 10),
        Text('هذه عملية تجريبية تضيف رصيداً افتراضياً، وليست تحويلاً مالياً حقيقياً.', style: Theme.of(context).textTheme.bodySmall),
      ]),
      actions: [
        TextButton(onPressed: submitting ? null : () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
        FilledButton.icon(onPressed: submitting ? null : () async {
          final amount = int.tryParse(amountController.text.trim());
          if (amount == null || amount < 1) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('أدخل مبلغاً صحيحاً أكبر من صفر.')));
            return;
          }
          setState(() => submitting = true);
          final success = await onSubmit(amount, provider);
          if (dialogContext.mounted && success) Navigator.pop(dialogContext);
          if (dialogContext.mounted && !success) setState(() => submitting = false);
        }, icon: submitting ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.add), label: Text(submitting ? 'جارٍ الشحن...' : 'تأكيد الشحن')),
      ],
    ),
  ));
  amountController.dispose();
}
