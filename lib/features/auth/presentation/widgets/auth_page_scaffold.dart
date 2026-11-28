import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthPageScaffold extends StatelessWidget {
  const AuthPageScaffold({
    super.key,
    required this.title,
    required this.formKey,
    required this.isLoading,
    required this.errorMessage,
    required this.children,
  });

  final String title;
  final GlobalKey<FormState> formKey;
  final RxBool isLoading;
  final RxnString errorMessage;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.wifi_rounded, size: 56),
                  const SizedBox(height: 20),
                  ...children,
                  const SizedBox(height: 12),
                  Obx(() {
                    final message = errorMessage.value;
                    if (message == null || message.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Theme.of(context).colorScheme.error),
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
}
