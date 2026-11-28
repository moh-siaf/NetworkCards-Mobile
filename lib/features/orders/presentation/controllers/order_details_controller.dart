import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/entities/purchased_card_entity.dart';
import '../../domain/repositories/order_repository.dart';

class OrderDetailsController extends GetxController {
  OrderDetailsController(this._repository);
  final OrderRepository _repository;
  final order = Rxn<OrderEntity>();
  final cardGroups = <OrderCardGroupEntity>[].obs;
  final isLoadingCards = false.obs;
  final cardsError = RxnString();
  final isLoading = false.obs;
  final errorMessage = RxnString();
  final isCancelling = false.obs;

  Future<void> load(int id) async {
    isLoading.value = true; errorMessage.value = null;
    try { order.value = await _repository.getOrder(id); if (order.value?.status == 'paid') await loadCards(id); }
    on DioException catch (e) { errorMessage.value = e.response?.statusCode == 401 ? 'سجل الدخول لعرض تفاصيل الطلب.' : 'تعذر تحميل تفاصيل الطلب.'; }
    catch (_) { errorMessage.value = 'تعذر قراءة تفاصيل الطلب.'; }
    finally { isLoading.value = false; }
  }

  Future<void> cancelOrder(int id) async {
    if (isCancelling.value) return;
    isCancelling.value = true;
    try {
      await _repository.cancelOrder(id);
      await load(id);
      Get.snackbar('تم الإلغاء', 'تم إلغاء الطلب وإعادة الكروت إلى المخزون.');
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final message = status == 404
          ? 'الطلب غير موجود أو لا تملك صلاحية الوصول إليه.'
          : 'تعذر إلغاء الطلب. قد يكون تم دفعه أو انتهت صلاحيته.';
      Get.snackbar('تعذر الإلغاء', message);
    } catch (_) {
      Get.snackbar('تعذر الإلغاء', 'حدث خطأ أثناء إلغاء الطلب. حاول مجدداً.');
    } finally {
      isCancelling.value = false;
    }
  }

  Future<void> loadCards(int id) async {
    isLoadingCards.value = true; cardsError.value = null;
    try { cardGroups.assignAll(await _repository.getPurchasedCards(id)); }
    on DioException catch (e) { cardsError.value = e.response?.statusCode == 401 ? 'سجل الدخول لعرض الكروت.' : 'تعذر تحميل الكروت المشتراة.'; }
    catch (_) { cardsError.value = 'تعذر قراءة بيانات الكروت.'; }
    finally { isLoadingCards.value = false; }
  }

}
