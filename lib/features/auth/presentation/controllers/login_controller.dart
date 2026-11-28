import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../domain/usecases/login.dart';
import '../services/session_service.dart';

class LoginController extends GetxController {
  LoginController(this.loginUseCase, this.session);
  final Login loginUseCase;
  final SessionService session;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final errorMessage = RxnString();

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final result = await loginUseCase(email: emailController.text.trim(), password: passwordController.text);
      await session.save(token: result.token, userId: result.userId, name: result.name, accountType: result.accountType);
      final arguments = Get.arguments;
      final nextRoute = arguments is Map ? arguments['next'] as String? : null;
      if (nextRoute != null && nextRoute.isNotEmpty) {
        Get.offAllNamed(nextRoute);
      } else {
        Get.back(result: true);
      }
      Get.snackbar('تم تسجيل الدخول', 'مرحباً ${result.name}');
    } catch (error) {
      errorMessage.value = _message(error);
    } finally {
      isLoading.value = false;
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['message'] != null) return data['message'].toString();
      if (error.response?.statusCode == 401) return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
      if (error.response == null) return 'تعذر الاتصال بالخادم. تحقق من الاتصال وعنوان API.';
    }
    return error.toString().replaceFirst('Exception: ', '');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
