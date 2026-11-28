import 'package:get/get.dart';
import '../../features/settings/presentation/bindings/settings_binding.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/profile/presentation/bindings/profile_binding.dart';
import '../../features/profile/presentation/pages/profile_page.dart';

import '../../features/catalog/presentation/bindings/catalog_binding.dart';
import '../../features/catalog/presentation/pages/catalog_page.dart';
import '../../features/orders/presentation/bindings/purchase_binding.dart';
import '../../features/orders/presentation/pages/purchase_page.dart';
import '../../features/orders/presentation/bindings/checkout_binding.dart';
import '../../features/orders/presentation/pages/checkout_page.dart';
import '../../features/orders/presentation/bindings/orders_binding.dart';
import '../../features/orders/presentation/bindings/order_details_binding.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/owner/presentation/bindings/owner_binding.dart';
import '../../features/owner/presentation/pages/owner_page.dart';
import '../../features/wallet/presentation/bindings/wallet_binding.dart';
import '../../features/wallet/presentation/pages/wallet_page.dart';
import '../../features/customer_wallet/presentation/bindings/customer_wallet_binding.dart';
import '../../features/customer_wallet/presentation/pages/customer_wallet_page.dart';
import '../../features/notifications/presentation/bindings/notifications_binding.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/bindings/login_binding.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/verify_email_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/auth/presentation/bindings/register_binding.dart';
import '../../features/auth/presentation/bindings/verify_email_binding.dart';
import '../../features/auth/presentation/bindings/forgot_password_binding.dart';
import '../../features/auth/presentation/bindings/reset_password_binding.dart';
import '../../features/auth/presentation/middleware/auth_middleware.dart';
import '../../features/auth/presentation/middleware/account_type_middleware.dart';

abstract final class AppPages {
  static const initial = AppRoutes.home;

  static final routes = <GetPage<void>>[
    GetPage<void>(name: AppRoutes.settings, page: () => const SettingsPage(), binding: SettingsBinding()),
    GetPage<void>(name: AppRoutes.profile, page: () => const ProfilePage(), binding: ProfileBinding(), middlewares: [AuthMiddleware()]),
    GetPage<void>(name: AppRoutes.login, page: () => const LoginPage(), binding: LoginBinding()),
    GetPage<void>(name: '/auth/register', page: () => const RegisterPage(), binding: RegisterBinding()),
    GetPage<void>(name: '/auth/verify-email', page: () => const VerifyEmailPage(), binding: VerifyEmailBinding()),
    GetPage<void>(name: '/auth/forgot-password', page: () => const ForgotPasswordPage(), binding: ForgotPasswordBinding()),
    GetPage<void>(name: '/auth/reset-password', page: () => const ResetPasswordPage(), binding: ResetPasswordBinding()),
    GetPage<void>(name: AppRoutes.home, page: () => const CatalogPage(), binding: CatalogBinding()),
    GetPage<void>(name: AppRoutes.purchase, page: () => const PurchasePage(), binding: PurchaseBinding(), middlewares: [AuthMiddleware()]),
    GetPage<void>(name: AppRoutes.checkout, page: () => const CheckoutPage(), binding: CheckoutBinding(), middlewares: [AuthMiddleware()]),
    GetPage<void>(name: AppRoutes.orders, page: () => const OrdersPage(), binding: OrdersBinding(), middlewares: [AuthMiddleware()]),
    GetPage<void>(name: AppRoutes.orderDetails, page: () => const OrderDetailsPage(), binding: OrderDetailsBinding(), middlewares: [AuthMiddleware()]),
    GetPage<void>(name: AppRoutes.owner, page: () => const OwnerPage(), binding: OwnerBinding(), middlewares: [AuthMiddleware(), AccountTypeMiddleware('owner')]),
    GetPage<void>(name: AppRoutes.wallet, page: () => const WalletPage(), binding: WalletBinding(), middlewares: [AuthMiddleware(), AccountTypeMiddleware('owner')]),
    GetPage<void>(name: AppRoutes.customerWallet, page: () => const CustomerWalletPage(), binding: CustomerWalletBinding(), middlewares: [AuthMiddleware(), AccountTypeMiddleware('customer')]),
    GetPage<void>(name: AppRoutes.notifications, page: () => const NotificationsPage(), binding: NotificationsBinding(), middlewares: [AuthMiddleware()]),
  ];
}
