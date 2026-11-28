import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/verify_email.dart';
import '../../domain/usecases/request_password_reset.dart';
import '../../domain/usecases/reset_password.dart';
import '../services/session_service.dart';

class AuthFlowController extends GetxController {
  AuthFlowController(this.registerUseCase, this.verifyUseCase, this.requestResetUseCase, this.resetUseCase, this.session);
  final Register registerUseCase;
  final VerifyEmail verifyUseCase;
  final RequestPasswordReset requestResetUseCase;
  final ResetPassword resetUseCase;
  final SessionService session;
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final code = TextEditingController();
  final loading = false.obs;
  final error = RxnString();
  String get currentEmail => email.text.trim();

  Future<void> register() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    if (password.text != confirmPassword.text) { error.value = 'كلمتا المرور غير متطابقتين.'; return; }
    await _run(() async {
      await registerUseCase(name: name.text.trim(), email: currentEmail, phone: phone.text.trim(), password: password.text);
      Get.toNamed('/auth/verify-email', arguments: currentEmail);
      Get.snackbar('تحقق من بريدك', 'أرسلنا رمز التحقق إلى بريدك الإلكتروني.');
    });
  }

  Future<void> verifyEmail() async {
    if (code.text.trim().length != 6) { error.value = 'أدخل رمز التحقق المكوّن من 6 أرقام.'; return; }
    await _run(() async {
      final result = await verifyUseCase(email: currentEmail, code: code.text.trim());
      await session.save(token: result.token, userId: result.userId, name: result.name, accountType: result.accountType);
      Get.offAllNamed('/');
    });
  }

  Future<void> requestReset() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    await _run(() async {
      await requestResetUseCase(email: currentEmail);
      Get.toNamed('/auth/reset-password', arguments: currentEmail);
      Get.snackbar('تم الإرسال', 'إذا كان البريد مسجلاً فسيصلك رمز إعادة التعيين.');
    });
  }

  Future<void> reset() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    if (password.text != confirmPassword.text) { error.value = 'كلمتا المرور غير متطابقتين.'; return; }
    await _run(() async {
      await resetUseCase(email: currentEmail, code: code.text.trim(), password: password.text);
      Get.offAllNamed('/login');
      Get.snackbar('تم التحديث', 'يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة.');
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    if (loading.value) return;
    loading.value = true; error.value = null;
    try { await action(); } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        if (data is Map && data['errors'] is Map) {
          final errors = data['errors'] as Map;
          error.value = errors.values.expand((v) => v is List ? v : [v]).join('\n');
        } else if (data is Map && data['message'] != null) { error.value = data['message'].toString(); }
        else if (e.response == null) { error.value = 'تعذر الاتصال بالخادم.'; }
        else { error.value = 'تعذر إكمال العملية.'; }
      } else { error.value = e.toString().replaceFirst('Exception: ', ''); }
    } finally { loading.value = false; }
  }

  @override void onClose() { name.dispose(); email.dispose(); phone.dispose(); password.dispose(); confirmPassword.dispose(); code.dispose(); super.onClose(); }
}
