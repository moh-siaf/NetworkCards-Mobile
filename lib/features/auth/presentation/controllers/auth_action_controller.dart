import 'package:dio/dio.dart';
import 'package:get/get.dart';

abstract class AuthActionController extends GetxController {
  final isLoading = false.obs;
  final errorMessage = RxnString();

  Future<void> runAction(Future<void> Function() action) async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = null;
    try {
      await action();
    } catch (error) {
      errorMessage.value = _message(error);
    } finally {
      isLoading.value = false;
    }
  }

  String _message(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['errors'] is Map) {
        final errors = data['errors'] as Map;
        return errors.values
            .expand((value) => value is List ? value : [value])
            .join('\n');
      }
      if (data is Map && data['message'] != null) {
        return data['message'].toString();
      }
      if (error.response == null) return 'تعذر الاتصال بالخادم.';
      return 'تعذر إكمال العملية.';
    }
    return error.toString().replaceFirst('Exception: ', '');
  }
}
