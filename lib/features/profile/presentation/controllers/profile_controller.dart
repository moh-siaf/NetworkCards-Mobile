import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../../auth/presentation/services/session_service.dart';

class ProfileController extends GetxController {
  ProfileController(this.repository, this.session);
  final ProfileRepository repository;
  final SessionService session;
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmationController = TextEditingController();
  final isLoading = false.obs;
  final isSaving = false.obs;
  final isChangingPassword = false.obs;
  final error = RxnString();
  final profile = Rxn<ProfileEntity>();

  @override void onInit() { super.onInit(); load(); }
  Future<void> load() async {
    isLoading.value = true; error.value = null;
    try {
      final result = await repository.getProfile();
      profile.value = result; nameController.text = result.name; phoneController.text = result.phone ?? '';
    } catch (e) { error.value = _message(e); } finally { isLoading.value = false; }
  }
  Future<void> saveProfile() async {
    if (nameController.text.trim().isEmpty) { error.value = 'الاسم مطلوب.'; return; }
    isSaving.value = true; error.value = null;
    try {
      final result = await repository.updateProfile(name: nameController.text.trim(), phone: phoneController.text.trim().isEmpty ? null : phoneController.text.trim());
      profile.value = result;
      await session.updateUserName(result.name);
      Get.snackbar('تم', 'تم تحديث بيانات الحساب.');
    } catch (e) { error.value = _message(e); } finally { isSaving.value = false; }
  }
  Future<void> changePassword() async {
    final current = currentPasswordController.text; final password = passwordController.text;
    if (current.isEmpty || password.length < 8 || password != confirmationController.text) { error.value = 'تحقق من كلمات المرور؛ الجديدة 8 أحرف على الأقل ويجب أن تتطابق.'; return; }
    isChangingPassword.value = true; error.value = null;
    try {
      await repository.updatePassword(currentPassword: current, password: password, passwordConfirmation: confirmationController.text);
      currentPasswordController.clear(); passwordController.clear(); confirmationController.clear();
      Get.snackbar('تم', 'تم تغيير كلمة المرور.');
    } catch (e) { error.value = _message(e); } finally { isChangingPassword.value = false; }
  }
  String _message(Object exception) {
    if (exception is DioException) {
      final data = exception.response?.data;
      if (data is Map && data['message'] != null) return data['message'].toString();
      return exception.response?.statusCode == 401 ? 'انتهت الجلسة. سجل الدخول مجدداً.' : 'تعذر الاتصال بالخادم. حاول مرة أخرى.';
    }
    return 'حدث خطأ غير متوقع.';
  }
  @override void onClose() { nameController.dispose(); phoneController.dispose(); currentPasswordController.dispose(); passwordController.dispose(); confirmationController.dispose(); super.onClose(); }
}
