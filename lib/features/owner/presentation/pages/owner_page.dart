import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/shared/widgets/app_state_message.dart';
import '../controllers/owner_controller.dart';
import '../widgets/dialogs/import_cards_dialog.dart';
import '../widgets/dialogs/network_form_dialog.dart';
import '../widgets/dialogs/package_form_dialog.dart';
import '../widgets/owner_network_card.dart';

class OwnerPage extends GetView<OwnerController> {
  const OwnerPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('إدارة الشبكات'), actions: [
          IconButton(
            tooltip: 'المحفظة',
            onPressed: () => Get.toNamed(AppRoutes.wallet),
            icon: const Icon(Icons.account_balance_wallet_outlined),
          ),
        ]),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => showNetworkFormDialog(context, controller),
          icon: const Icon(Icons.add),
          label: const Text('إضافة شبكة'),
        ),
        body: Obx(() {
          if (controller.loading.value && controller.networks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.message.value != null && controller.networks.isEmpty) {
            return AppStateMessage(
              message: controller.message.value!,
              icon: Icons.error_outline,
              onRetry: controller.loadNetworks,
            );
          }
          if (controller.networks.isEmpty) {
            return const AppStateMessage(
              message: 'لا توجد شبكات مضافة بعد.',
              icon: Icons.wifi_off_outlined,
            );
          }
          return RefreshIndicator(
            onRefresh: controller.loadNetworks,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
              itemCount: controller.networks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final network = controller.networks[index];
                final selected = controller.selectedNetwork.value?['id'] == network['id'];
                return OwnerNetworkCard(
                  network: network,
                  isSelected: selected,
                  isLoading: controller.loading.value,
                  packages: selected ? controller.packages : const [],
                  onExpand: () => controller.selectNetwork(network),
                  onEdit: () => showNetworkFormDialog(context, controller, network: network),
                  onDelete: () => _confirmDeleteNetwork(context, network, controller),
                  onDeletePackage: controller.deletePackage,
                  onAddPackage: () {
                    controller.selectNetwork(network).then((_) {
                      showPackageFormDialog(context, controller);
                    });
                  },
                  onEditPackage: (package) => showPackageFormDialog(context, controller, package: package),
                  onImportCards: (packageId) => showImportCardsDialog(context, controller, packageId),
                );
              },
            ),
          );
        }),
      );
}


void _confirmDeleteNetwork(BuildContext context, Map<String, dynamic> network, OwnerController controller) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('حذف الشبكة'),
      content: Text('هل تريد حذف شبكة «${network['name'] ?? ''}»؟'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
        FilledButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            controller.deleteNetwork((network['id'] as num).toInt());
          },
          child: const Text('حذف'),
        ),
      ],
    ),
  );
}
