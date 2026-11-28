import 'package:flutter/material.dart';
import '../../domain/entities/order_entity.dart';

class OrderListTile extends StatelessWidget {
  const OrderListTile({super.key, required this.order, required this.onTap});
  final OrderEntity order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final networkName = order.items.isEmpty ? 'طلب شبكة الإنترنت' : order.items.first.networkName;
    final packageName = order.items.isEmpty ? 'باقة إنترنت' : order.items.first.packageName;
    final status = _status(order.status);
    final count = order.items.fold<int>(0, (sum, item) => sum + item.quantity);
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20), onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: .45))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 46, height: 46, decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(14)), child: Icon(Icons.receipt_long_rounded, color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(networkName, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 3),
                Text(packageName, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(30)), child: Text(status, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 11, fontWeight: FontWeight.w700))),
            ]),
            const SizedBox(height: 15),
            Divider(height: 1, color: Theme.of(context).dividerColor.withValues(alpha: .5)),
            const SizedBox(height: 12),
            Row(children: [
              Icon(Icons.confirmation_number_outlined, size: 17, color: Theme.of(context).colorScheme.onSurfaceVariant),
              const SizedBox(width: 6),
              Text('$count كرت', style: Theme.of(context).textTheme.bodySmall),
              const Spacer(),
              Text('الإجمالي', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(width: 8),
              Text('${order.total} ${order.currency}', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.onSurface)),
              const SizedBox(width: 4),
              Icon(Icons.arrow_forward_ios_rounded, size: 13, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ]),
          ]),
        ),
      ),
    );
  }

  String _status(String value) => switch (value) { 'pending' => 'بانتظار الدفع', 'paid' => 'مدفوع', 'cancelled' => 'ملغي', 'expired' => 'منتهي', _ => value };
}
