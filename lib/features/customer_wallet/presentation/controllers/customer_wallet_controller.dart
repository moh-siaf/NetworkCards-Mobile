import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../data/datasources/customer_wallet_remote_data_source.dart';

class CustomerWalletController extends GetxController {
  CustomerWalletController(this._source);
  final CustomerWalletRemoteDataSource _source;

  final balance = 0.obs;
  final currency = 'YER'.obs;
  final transactions = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;
  final error = RxnString();
  final isTopUpProcessing = false.obs;

  @override
  void onInit() { super.onInit(); load(); }

  Future<bool> topUp({required int amount, required String provider}) async {
    if (isTopUpProcessing.value || amount <= 0) return false;
    isTopUpProcessing.value = true;
    try {
      await _source.mockTopUp(amount: amount, provider: provider, idempotencyKey: 'wallet-topup-${DateTime.now().microsecondsSinceEpoch}');
      await load();
      Get.snackbar('تمت إضافة الرصيد', 'تم شحن محفظة جوالي تجريبياً.');
      return true;
    } on DioException catch (e) {
      final message = e.response?.statusCode == 404
          ? 'الشحن التجريبي متاح في بيئة التطوير فقط. تحقق من PAYMENT_MOCK_ENABLED.'
          : 'تعذر شحن المحفظة. حاول مجدداً.';
      Get.snackbar('تعذر الشحن', message);
      return false;
    } finally { isTopUpProcessing.value = false; }
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = null;
    try {
      final walletData = await _source.wallet();
      final transactionData = await _source.transactions();
      balance.value = (walletData['balance'] as num?)?.toInt() ?? 0;
      currency.value = walletData['currency']?.toString() ?? 'YER';
      transactions.assignAll(transactionData);
    } on DioException catch (e) {
      error.value = e.response?.statusCode == 401
          ? 'سجّل الدخول لعرض محفظتك.'
          : e.response?.statusCode == 403
              ? 'هذه المحفظة متاحة لحسابات العملاء فقط.'
              : 'تعذر تحميل المحفظة. تحقق من الاتصال وحاول مجدداً.';
    } catch (_) {
      error.value = 'تعذر قراءة بيانات المحفظة.';
    } finally {
      isLoading.value = false;
    }
  }
}
