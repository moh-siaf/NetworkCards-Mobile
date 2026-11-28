import 'package:flutter/material.dart';
import '../../domain/entities/order_entity.dart';

class CheckoutOrderSummary extends StatelessWidget {
  const CheckoutOrderSummary({super.key, required this.order});
  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final item = order.items.isEmpty ? null : order.items.first;
    final textTheme = Theme.of(context).textTheme;
    return Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.receipt_long_outlined), const SizedBox(width: 8), Text('ملخص الطلب', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))]),
      const SizedBox(height: 16),
      _SummaryRow(label: 'الشبكة', value: item?.networkName ?? '—'),
      const SizedBox(height: 10),
      _SummaryRow(label: 'نوع الكرت', value: item?.packageName ?? '—'),
      const Divider(height: 24),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('الإجمالي', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)), Text('${order.total} ${order.currency}', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface))]),
    ])));
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});
  final String label; final String value;
  @override Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)), const SizedBox(width: 12), Flexible(child: Text(value, textAlign: TextAlign.end, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600))) ]);
}
