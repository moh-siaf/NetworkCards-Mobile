import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/shared/widgets/app_state_message.dart';
import '../controllers/wallet_controller.dart';
import '../widgets/wallet_balance_card.dart';
import '../widgets/wallet_transaction_tile.dart';
import '../widgets/withdrawal_request_dialog.dart';
import '../widgets/withdrawal_tile.dart';

class WalletPage extends GetView<WalletController> {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('المحفظة المالية'),
          actions: [IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh))],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => showWithdrawalRequestDialog(controller),
          icon: const Icon(Icons.payments_outlined),
          label: const Text('طلب سحب'),
        ),
        body: Obx(() {
          if (controller.loading.value && controller.transactions.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.error.value != null && controller.transactions.isEmpty) {
            return AppStateMessage(
              message: controller.error.value!,
              icon: Icons.error_outline,
              onRetry: controller.load,
            );
          }
          return RefreshIndicator(
            onRefresh: controller.load,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                WalletBalanceCard(balance: controller.balance.value, currency: controller.currency.value),
                const SizedBox(height: 18),
                Text('طلبات السحب', style: Theme.of(context).textTheme.titleLarge),
                if (controller.withdrawals.isEmpty)
                  const AppStateMessage(message: 'لا توجد طلبات سحب.', icon: Icons.outbox_outlined)
                else
                  ...controller.withdrawals.map((item) => WithdrawalTile(withdrawal: item, currency: controller.currency.value)),
                const Divider(height: 28),
                Text('سجل المحفظة', style: Theme.of(context).textTheme.titleLarge),
                if (controller.transactions.isEmpty)
                  const AppStateMessage(message: 'لا توجد عمليات مالية بعد.', icon: Icons.receipt_long_outlined)
                else
                  ...controller.transactions.map((item) => WalletTransactionTile(transaction: item, currency: controller.currency.value)),
              ],
            ),
          );
        }),
      );
}
