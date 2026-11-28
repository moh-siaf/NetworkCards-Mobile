
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/network_entity.dart';
import '../../../../app/routes/app_routes.dart';
import '../controllers/catalog_controller.dart';
import '../../../auth/presentation/services/session_service.dart';
import '../../../../core/shared/widgets/app_state_message.dart';
import '../../../../core/shared/widgets/app_brand.dart';

class CatalogPage extends GetView<CatalogController> {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppBrand(),
        titleSpacing: 16,
        actions: [
          IconButton(
            tooltip: 'الإشعارات',
            onPressed: () {
              final session = Get.find<SessionService>();
              Get.toNamed(
                session.isAuthenticated
                    ? AppRoutes.notifications
                    : AppRoutes.login,
              );
            },
            icon: Icon(
              Icons.notifications_none_rounded,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.iconDark
                  : AppColors.iconLight,
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          final session = Get.find<SessionService>();
          if (index == 1) {
            Get.toNamed(
              session.isAuthenticated
                  ? AppRoutes.orders
                  : AppRoutes.login,
            );
          }
          if (index == 2) {
            Get.toNamed(
              session.isAuthenticated
                  ? AppRoutes.profile
                  : AppRoutes.login,
            );
          }
          if (index == 3) Get.toNamed(AppRoutes.settings);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.wifi_rounded),
            label: 'الشبكات',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'طلباتي',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'حسابي',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'الإعدادات',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value != null) {
          return _MessageState(
            message: controller.errorMessage.value!,
            onRetry: controller.loadNetworks,
          );
        }

        if (controller.networks.isEmpty) {
          return const _MessageState(
            message: 'لا توجد شبكات متاحة حالياً.',
          );
        }

        return RefreshIndicator(
          onRefresh: controller.loadNetworks,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: controller.networks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) => _NetworkTile(
              network: controller.networks[index],
              onTap: () => _showPackages(
                context,
                controller.networks[index],
              ),
            ),
          ),
        );
      }),
    );
  }

  void _showPackages(BuildContext context, NetworkEntity network) {
    controller.loadPackages(network.id);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => Obx(() {
        if (controller.isLoadingPackages.value) {
          return const SizedBox(
            height: 220,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (controller.packageErrorMessage.value != null) {
          return SizedBox(
            height: 220,
            child: _MessageState(
              message: controller.packageErrorMessage.value!,
              onRetry: () => controller.loadPackages(network.id),
            ),
          );
        }

        if (controller.packages.isEmpty) {
          return const SizedBox(
            height: 180,
            child: _MessageState(
              message: 'لا توجد باقات متاحة لهذه الشبكة.',
            ),
          );
        }

        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              Text(
                network.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              ...controller.packages.map(
                    (package) => Card(
                  child: ListTile(
                    title: Text(package.name),
                    subtitle: Text(
                      '${package.availableCardsCount} كرت متاح',
                    ),
                    trailing: Text(
                      '${package.price} ${package.currency}',
                    ),
                    onTap: package.availableCardsCount < 1
                        ? null
                        : () {
                      Get.toNamed(
                        AppRoutes.purchase,
                        arguments: {
                          'packageId': package.id,
                          'packageName': package.name,
                          'networkName': network.name,
                          'price': package.price,
                          'currency': package.currency,
                          'available': package.availableCardsCount,
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _NetworkTile extends StatelessWidget {
  const _NetworkTile({
    required this.network,
    required this.onTap,
  });

  final NetworkEntity network;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      leading: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          Icons.wifi_rounded,
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.iconDark
              : AppColors.iconLight,
          size: 27,
        ),
      ),
      title: Text(
        network.name,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ),
      subtitle: network.description == null ||
          network.description!.isEmpty
          ? null
          : Text(
        network.description!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'تفاصيل الشبكة',
            onPressed: () => _showNetworkInfo(context),
            icon: Icon(
              Icons.info_outline_rounded,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.iconDark
                  : AppColors.iconLight,
            ),
          ),
           Icon(
            Icons.chevron_right_rounded,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.iconDark
                : AppColors.iconLight,
          ),
        ],
      ),
      onTap: onTap,
    ),
  );

  void _showNetworkInfo(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.iconDark
                        : AppColors.iconLight,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'تفاصيل الشبكة',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                network.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                (network.description?.trim().isNotEmpty ?? false)
                    ? network.description!
                    : 'لا توجد تفاصيل إضافية لهذه الشبكة حالياً.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.message,
    this.onRetry,
  });

  final String message;
  final Future<void> Function()? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: onRetry,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ],
      ),
    ),
  );
}
