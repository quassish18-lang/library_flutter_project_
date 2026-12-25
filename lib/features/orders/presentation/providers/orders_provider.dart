import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../../data/models/order_model.dart';
import '../../data/order_repository.dart';

class OrdersFilter {
  final String? status;
  final int page;

  const OrdersFilter({
    this.status,
    this.page = 1,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrdersFilter &&
          other.status == status &&
          other.page == page;

  @override
  int get hashCode => Object.hash(status, page);
}

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return OrderRepository(dio);
});

/// الفلتر المختار في شاشة "طلباتي" (null = الكل)
final selectedOrderStatusProvider = StateProvider<String?>((ref) => null);

/// قائمة طلبات المستعير
final ordersProvider =
    FutureProvider.autoDispose.family<PaginatedOrders, OrdersFilter>(
  (ref, filter) async {
    return ref.read(orderRepositoryProvider).getOrders(
          status: filter.status,
          page: filter.page,
        );
  },
);

/// تفاصيل طلب محدد
final orderDetailsProvider =
    FutureProvider.autoDispose.family<OrderModel, int>((ref, orderId) async {
  return ref.read(orderRepositoryProvider).getOrderDetails(orderId);
});

/// أرشيف الكتب/الطلبات المستعارة سابقاً
final archiveOrdersProvider =
    FutureProvider.autoDispose<List<OrderModel>>((ref) async {
  return ref.read(orderRepositoryProvider).getArchive();
});

/// تنفيذ زر "تم الاستلام" وتحديث الشاشات المرتبطة تلقائياً
final markOrderReceivedProvider =
    Provider<Future<void> Function(int orderId)>((ref) {
  return (int orderId) async {
    await ref.read(orderRepositoryProvider).markAsReceived(orderId);
    ref.invalidate(orderDetailsProvider(orderId));
    ref.invalidate(ordersProvider);
    ref.invalidate(archiveOrdersProvider);
  };
});