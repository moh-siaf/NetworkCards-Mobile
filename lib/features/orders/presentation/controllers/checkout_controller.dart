import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/routes/app_routes.dart';
import '../../domain/entities/order_entity.dart';
import '../../../customer_wallet/data/datasources/customer_wallet_remote_data_source.dart';
import '../../domain/repositories/order_repository.dart';

class CheckoutController extends GetxController {
  CheckoutController(this._repository, this._walletSource);

  final OrderRepository _repository;
  final CustomerWalletRemoteDataSource _walletSource;
  final order = Rxn<OrderEntity>();
  final walletBalance = RxnInt();
  final walletCurrency = RxnString();
  final isLoading = false.obs;
  final isProcessing = false.obs;
  final errorMessage = RxnString();
  final resultMessage = RxnString();
  final isTopUpProcessing = false.obs;
  final selectedPaymentProvider = 'jawali'.obs;
  static const demoPaymentProviders = <String, String>{'jawali': 'محفظة جوالي', 'jeeb': 'جيب', 'one_cash': 'ون كاش', 'cash': 'كاش'};

  String? _idempotencyKey;
  int? _activeOrderId;

  String _storageKey(int orderId) => 'wallet_payment_${orderId}_key';

  Future<void> load(int orderId) async {
    if (isLoading.value) return;
    _activeOrderId = orderId;
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final results = await Future.wait([
        _repository.getOrder(orderId),
        _repository.getCustomerWallet(),
      ]);
      order.value = results[0] as OrderEntity;
      final wallet = results[1] as Map<String, dynamic>;
      walletBalance.value = (wallet['balance'] as num?)?.toInt() ?? 0;
      walletCurrency.value = wallet['currency']?.toString() ?? 'YER';
      final preferences = await SharedPreferences.getInstance();
      _idempotencyKey = preferences.getString(_storageKey(orderId));
      if (order.value!.status != 'pending') {
        await _clearAttempt(orderId);
        resultMessage.value = order.value!.status == 'paid'
            ? 'تم دفع هذا الطلب مسبقاً.'
            : 'الطلب لم يعد متاحاً للدفع.';
      }
    } on DioException catch (e) {
      errorMessage.value = e.response?.statusCode == 401
          ? 'سجل الدخول لعرض محفظتك وإكمال الطلب.'
          : 'تعذر تحميل الطلب أو رصيد المحفظة. حاول مجدداً.';
    } catch (_) {
      errorMessage.value = 'تعذر تحميل بيانات الدفع.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> topUpWallet({required int amount, required String provider}) async {
    if (isTopUpProcessing.value || amount <= 0) return false;
    isTopUpProcessing.value = true;
    errorMessage.value = null;
    try {
      await _walletSource.mockTopUp(amount: amount, provider: provider, idempotencyKey: 'checkout-topup-${DateTime.now().microsecondsSinceEpoch}');
      final wallet = await _repository.getCustomerWallet();
      walletBalance.value = (wallet['balance'] as num?)?.toInt() ?? 0;
      walletCurrency.value = wallet['currency']?.toString() ?? 'YER';
      resultMessage.value = 'تمت إضافة الرصيد التجريبي إلى محفظة جوالي.';
      return true;
    } on DioException catch (e) {
      errorMessage.value = e.response?.statusCode == 404
          ? 'الشحن التجريبي متاح في بيئة التطوير فقط. تحقق من PAYMENT_MOCK_ENABLED.'
          : 'تعذر شحن المحفظة. حاول مجدداً.';
      return false;
    } catch (_) { errorMessage.value = 'تعذر إكمال الشحن التجريبي.'; return false; }
    finally { isTopUpProcessing.value = false; }
  }

  Future<void> payWithSelectedDemoProvider() async {
    final provider = selectedPaymentProvider.value;
    final current = order.value;
    if (current == null) return;
    if (provider == 'jawali') {
      await payFromWallet();
      return;
    }
    if (current.status != 'pending' || isProcessing.value || isTopUpProcessing.value) return;
    final funded = await topUpWallet(amount: current.total, provider: provider);
    if (funded) await payFromWallet();
  }

  Future<void> payFromWallet() async {
    final current = order.value;
    final orderId = _activeOrderId;
    if (current == null || orderId == null || isProcessing.value || current.status != 'pending') return;
    if (walletCurrency.value != current.currency) {
      errorMessage.value = 'عملة المحفظة لا تطابق عملة الطلب.';
      return;
    }
    if ((walletBalance.value ?? 0) < current.total) {
      errorMessage.value = 'رصيد محفظة جوالي غير كافٍ لإتمام الطلب.';
      return;
    }

    isProcessing.value = true;
    errorMessage.value = null;
    resultMessage.value = null;
    try {
      // Refresh server state before payment; the backend still performs the authoritative checks.
      final latest = await _repository.getOrder(orderId);
      order.value = latest;
      if (latest.status != 'pending') {
        resultMessage.value = latest.status == 'paid' ? 'تم دفع الطلب مسبقاً.' : 'الطلب لم يعد متاحاً للدفع.';
        await _clearAttempt(orderId);
        return;
      }

      final preferences = await SharedPreferences.getInstance();
      _idempotencyKey ??= 'wallet-$orderId-${DateTime.now().microsecondsSinceEpoch}';
      await preferences.setString(_storageKey(orderId), _idempotencyKey!);
      await _repository.payWithWallet(orderId: orderId, idempotencyKey: _idempotencyKey!);

      order.value = await _repository.getOrder(orderId);
      final wallet = await _repository.getCustomerWallet();
      walletBalance.value = (wallet['balance'] as num?)?.toInt() ?? 0;
      walletCurrency.value = wallet['currency']?.toString() ?? current.currency;
      await _clearAttempt(orderId);

      if (order.value?.status == 'paid') {
        resultMessage.value = 'تم الدفع وتسليم الكروت بنجاح.';
        Get.offNamed(AppRoutes.orderDetails, arguments: orderId);
      } else {
        errorMessage.value = 'لم يؤكد الخادم اكتمال الدفع. حدّث حالة الطلب.';
      }
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 422) {
        errorMessage.value = _serverMessage(e.response?.data) ?? 'تعذر الدفع. تحقق من الرصيد وصلاحية الطلب.';
      } else if (status == 401) {
        errorMessage.value = 'انتهت جلسة الدخول. سجل الدخول ثم حاول مجدداً.';
      } else {
        errorMessage.value = 'تعذر تأكيد الدفع بسبب الاتصال. أعد المحاولة؛ ستُستخدم العملية نفسها لمنع الخصم المكرر.';
      }
    } catch (_) {
      errorMessage.value = 'تعذر إكمال الدفع. حدّث حالة الطلب قبل إعادة المحاولة.';
    } finally {
      isProcessing.value = false;
    }
  }

  String? _serverMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map && errors.isNotEmpty) {
        final first = errors.values.first;
        if (first is List && first.isNotEmpty) return first.first.toString();
      }
      if (data['message'] is String) return data['message'] as String;
    }
    return null;
  }

  Future<void> _clearAttempt(int orderId) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_storageKey(orderId));
    _idempotencyKey = null;
  }
}
