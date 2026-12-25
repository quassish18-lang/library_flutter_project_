import 'package:dio/dio.dart';

import 'models/order_model.dart';

class PaginatedOrders {
  final List<OrderModel> items;
  final int currentPage;
  final int lastPage;
  final int total;

  const PaginatedOrders({
    required this.items,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  bool get hasMore => currentPage < lastPage;
}

class OrderRepository {
  final Dio _dio;

  OrderRepository(this._dio);

  /// جلب طلبات المستعير مع إمكانية الفلترة بالحالة والـ Pagination
  Future<PaginatedOrders> getOrders({
    String? status,
    int page = 1,
  }) async {
    final params = <String, dynamic>{
      'page': page,
      if (status != null && status.isNotEmpty) 'status': status,
    };

    final response = await _dio.get('/orders', queryParameters: params);
    final body = response.data;
    final data = body is Map<String, dynamic> ? body['data'] : body;

    if (data is List) {
      final orders = data
          .whereType<Map<String, dynamic>>()
          .map(OrderModel.fromJson)
          .toList();
      final meta = body is Map<String, dynamic>
          ? body['meta'] as Map<String, dynamic>?
          : null;
      return PaginatedOrders(
        items: orders,
        currentPage: (meta?['current_page'] as num?)?.toInt() ?? page,
        lastPage: (meta?['last_page'] as num?)?.toInt() ?? page,
        total: (meta?['total'] as num?)?.toInt() ?? orders.length,
      );
    }

    if (data is Map<String, dynamic>) {
      final list = (data['data'] ?? data['items'] ?? []) as List;
      final orders = list
          .whereType<Map<String, dynamic>>()
          .map(OrderModel.fromJson)
          .toList();
      final meta = data['meta'] as Map<String, dynamic>? ?? data;
      return PaginatedOrders(
        items: orders,
        currentPage: (meta['current_page'] as num?)?.toInt() ?? page,
        lastPage: (meta['last_page'] as num?)?.toInt() ?? page,
        total: (meta['total'] as num?)?.toInt() ?? orders.length,
      );
    }

    return const PaginatedOrders(
      items: [],
      currentPage: 1,
      lastPage: 1,
      total: 0,
    );
  }

  /// تفاصيل طلب محدد
  Future<OrderModel> getOrderDetails(int orderId) async {
    final response = await _dio.get('/orders/$orderId');
    final body = response.data as Map<String, dynamic>;
    final data = (body['data'] ?? body) as Map<String, dynamic>;
    return OrderModel.fromJson(data);
  }

  /// تغيير حالة الطلب من shipped إلى received من جهة المستعير
  Future<OrderModel?> markAsReceived(int orderId) async {
    final response = await _dio.patch(
      '/orders/$orderId/status',
      data: {'status': 'received'},
    );
    final body = response.data;
    if (body is Map<String, dynamic> && body['data'] is Map<String, dynamic>) {
      return OrderModel.fromJson(body['data'] as Map<String, dynamic>);
    }
    return null;
  }

  /// جلب أرشيف الطلبات المستعارة سابقاً
  Future<List<OrderModel>> getArchive() async {
    final response = await _dio.get('/orders/archive');
    final body = response.data;
    final data = body is Map<String, dynamic> ? body['data'] : body;

    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(OrderModel.fromJson)
          .toList();
    }

    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map<String, dynamic>>()
          .map(OrderModel.fromJson)
          .toList();
    }

    return [];
  }
}