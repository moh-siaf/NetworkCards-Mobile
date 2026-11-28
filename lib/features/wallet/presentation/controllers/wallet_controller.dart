import 'dart:math';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../domain/repositories/wallet_repository.dart';

class WalletController extends GetxController {
  WalletController(this._repository);
  final WalletRepository _repository;
  final balance = 0.obs;
  final currency = 'YER'.obs;
  final transactions = <Map<String, dynamic>>[].obs;
  final withdrawals = <Map<String, dynamic>>[].obs;
  final loading = false.obs;
  final error = RxnString();

  @override void onInit() { super.onInit(); load(); }
  Future<void> load() async {
    loading.value = true; error.value = null;
    try {
      final results = await Future.wait<dynamic>([_repository.wallet(), _repository.transactions(), _repository.withdrawals()]);
      balance.value = results[0].balance; currency.value = results[0].currency;
      transactions.assignAll(results[1] as List<Map<String, dynamic>>);
      withdrawals.assignAll(results[2] as List<Map<String, dynamic>>);
    } catch (e) { error.value = _error(e); } finally { loading.value = false; }
  }
  Future<void> withdraw({required String amountText, required String provider, required String destination}) async {
    final amount = int.tryParse(amountText.trim());
    if (amount == null || amount < 1 || destination.trim().length < 4) { Get.snackbar('بيانات غير صحيحة', 'تحقق من المبلغ وبيانات جهة الاستلام.'); return; }
    final key = '${DateTime.now().microsecondsSinceEpoch}-${Random.secure().nextInt(1 << 32)}';
    try {
      await _repository.requestWithdrawal(amount: amount, provider: provider, destination: destination.trim(), idempotencyKey: key);
      Get.back(); Get.snackbar('تم إرسال الطلب', 'تم تسجيل طلب السحب وهو بانتظار المعالجة.'); await load();
    } catch (e) { Get.snackbar('تعذر طلب السحب', _error(e)); }
  }
  String _error(Object e) {
    if (e is DioException && e.response?.statusCode == 401) return 'يلزم تسجيل الدخول بحساب صاحب الشبكة.';
    if (e is DioException && e.response?.statusCode == 403) return 'ليس لديك صلاحية الوصول إلى المحفظة.';
    if (e is DioException) { final data = e.response?.data; if (data is Map && data['message'] != null) return data['message'].toString(); return 'تعذر الاتصال بالخادم.'; }
    return 'حدث خطأ غير متوقع.';
  }
}
