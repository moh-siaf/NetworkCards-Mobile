import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_flow_controller.dart';

class RegisterPage extends GetView<AuthFlowController> {
  const RegisterPage({super.key});
  @override
  Widget build(BuildContext context) => _AuthForm(
    title: 'إنشاء حساب',
    children: [
      _field(controller.name, 'الاسم', icon: Icons.person_outline),
      _field(controller.email, 'البريد الإلكتروني',
          type: TextInputType.emailAddress, icon: Icons.email_outlined),
      _field(controller.phone, 'رقم الهاتف',
          type: TextInputType.phone, icon: Icons.phone_outlined),
      _field(controller.password, 'كلمة المرور',
          obscure: true, icon: Icons.lock_outline),
      _field(controller.confirmPassword, 'تأكيد كلمة المرور',
          obscure: true, icon: Icons.lock_outline),
      _submit('إنشاء الحساب', controller.register),
      TextButton(
        onPressed: () => Get.offNamed('/login'),
        child: const Text('لديك حساب؟ تسجيل الدخول'),
      ),
    ],
  );
}

class VerifyEmailPage extends GetView<AuthFlowController> {
  const VerifyEmailPage({super.key});
  @override
  Widget build(BuildContext context) {
    final email = Get.arguments?.toString() ?? '';
    controller.email.text = email;
    return _AuthForm(
      title: 'تأكيد البريد الإلكتروني',
      children: [
        Text(
          'أدخل الرمز المكوّن من 6 أرقام المرسل إلى $email',
          textAlign: TextAlign.center,
        ),
        _field(controller.code, 'رمز التحقق', type: TextInputType.number),
        _submit('تأكيد الحساب', controller.verifyEmail),
      ],
    );
  }
}

class ForgotPasswordPage extends GetView<AuthFlowController> {
  const ForgotPasswordPage({super.key});
  @override
  Widget build(BuildContext context) => _AuthForm(
    title: 'استعادة كلمة المرور',
    children: [
      const Text('أدخل بريدك الإلكتروني لإرسال رمز إعادة التعيين.'),
      _field(controller.email, 'البريد الإلكتروني',
          type: TextInputType.emailAddress),
      _submit('إرسال الرمز', controller.requestReset),
    ],
  );
}

class ResetPasswordPage extends GetView<AuthFlowController> {
  const ResetPasswordPage({super.key});
  @override
  Widget build(BuildContext context) {
    controller.email.text = Get.arguments?.toString() ?? '';
    return _AuthForm(
      title: 'تعيين كلمة مرور جديدة',
      children: [
        _field(controller.code, 'رمز التحقق', type: TextInputType.number),
        _field(controller.password, 'كلمة المرور الجديدة', obscure: true),
        _field(controller.confirmPassword, 'تأكيد كلمة المرور', obscure: true),
        _submit('تحديث كلمة المرور', controller.reset),
      ],
    );
  }
}

class _AuthForm extends GetView<AuthFlowController> {
  const _AuthForm({required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.wifi_rounded, size: 56),
                const SizedBox(height: 20),
                ...children.map(
                      (w) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: w,
                  ),
                ),
                Obx(() {
                  final value = controller.error.value;
                  return value == null
                      ? const SizedBox.shrink()
                      : Text(
                    value,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _field(
    TextEditingController c,
    String label, {
      TextInputType? type,
      bool obscure = false,
      IconData? icon,
    }) =>
    TextFormField(
      controller: c,
      keyboardType: type,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon == null ? null : Icon(icon),
      ),
      validator: (value) {
        final v = value?.trim() ?? '';
        if (v.isEmpty) return 'هذا الحقل مطلوب';
        if (type == TextInputType.emailAddress && !GetUtils.isEmail(v)) {
          return 'البريد الإلكتروني غير صحيح';
        }
        if (label.contains('كلمة المرور') && v.length < 8) {
          return 'كلمة المرور 8 أحرف على الأقل';
        }
        if (label == 'رمز التحقق' && !RegExp(r'^\d{6}$').hasMatch(v)) {
          return 'أدخل 6 أرقام';
        }
        return null;
      },
    );

Widget _submit(String text, VoidCallback onPressed) {
  final controller = Get.find<AuthFlowController>();
  return Obx(
        () => FilledButton(
      onPressed: controller.loading.value ? null : onPressed,
      child: controller.loading.value
          ? const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : Text(text),
    ),
  );
}