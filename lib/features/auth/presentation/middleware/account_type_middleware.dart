import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/session_service.dart';

class AccountTypeMiddleware extends GetMiddleware {
  AccountTypeMiddleware(this.requiredType);

  final String requiredType;

  @override
  RouteSettings? redirect(String? route) {
    final session = Get.find<SessionService>();
    if (!session.isAuthenticated) return null;
    if (session.accountType == requiredType) return null;

    return const RouteSettings(name: '/');
  }
}
