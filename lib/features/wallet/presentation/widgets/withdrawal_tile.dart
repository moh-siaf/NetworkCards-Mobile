import 'package:flutter/material.dart';

class WithdrawalTile extends StatelessWidget {
  const WithdrawalTile({super.key, required this.withdrawal, required this.currency});
  final Map<String, dynamic> withdrawal;
  final String currency;

  @override
  Widget build(BuildContext context) => ListTile(
        leading: const Icon(Icons.outbox),
        title: Text('${withdrawal['amount'] ?? 0} $currency'),
        subtitle: Text('${withdrawal['provider'] ?? ''} • ${_status(withdrawal['status'])}'),
        trailing: Text('#${withdrawal['id']}'),
      );

  String _status(dynamic value) => switch (value?.toString()) {
        'pending' => 'قيد المراجعة',
        'processing' => 'قيد التنفيذ',
        'completed' => 'مكتمل',
        'failed' => 'فشل',
        'cancelled' => 'ملغي',
        _ => value?.toString() ?? 'غير معروف',
      };
}
