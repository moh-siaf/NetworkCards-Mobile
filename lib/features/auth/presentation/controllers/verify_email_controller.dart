import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/usecases/verify_email.dart';
import '../services/session_service.dart';
import 'auth_action_controller.dart';

class VerifyEmailController extends AuthActionController {
  VerifyEmailController(this.verifyUseCase, this.session);
  final VerifyEmail verifyUseCase;
  final SessionService session;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    emailController.text = Get.arguments?.toString() ?? '';
  }

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    await runAction(() async {
      final result = await verifyUseCase(
        email: emailController.text.trim(),
        code: codeController.text.trim(),
      );
      await session.save(
        token: result.token,
        userId: result.userId,
        name: result.name,
        accountType: result.accountType,
      );
      Get.offAllNamed('/');
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    codeController.dispose();
    super.onClose();
  }
}
