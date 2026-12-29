import 'package:dio/dio.dart';

class OwnerRepository {
  final Dio _dio;

  OwnerRepository(this._dio);

  // إضافة كتاب جديد (POST /books)
  Future<void> createBook({
    required String title,
    required String author,
    required int categoryId,
    required int quantity,
    required double price,
    required String description,
  }) async {
    await _dio.post(
      '/books',
      data: {
        'title': title,
        'author': author,
        'category_id': categoryId,
        'quantity': quantity,
        'price': price,
        'description': description,
      },
    );
  }

  // تعديل بيانات كتاب موجود (PUT /books/{id})
  Future<void> updateBook({
    required int bookId,
    required String title,
    required String author,
    required int categoryId,
    required int quantity,
    required double price,
    required String description,
  }) async {
    await _dio.put(
      '/books/$bookId',
      data: {
        'title': title,
        'author': author,
        'category_id': categoryId,
        'quantity': quantity,
        'price': price,
        'description': description,
      },
    );
  }

  // حذف كتاب (DELETE /books/{id})
  Future<void> deleteBook(int bookId) async {
    await _dio.delete('/books/$bookId');
  }

  // تغيير حالة الطلب إلى "تم الإرسال" (PATCH /orders/{id}/status)
  // الباك-إند بينقص المخزون تلقائياً بـ Transaction
  Future<void> shipOrder(int orderId) async {
    await _dio.patch('/orders/$orderId/status', data: {'status': 'shipped'});
  }

  // تغيير حالة الدفع بين paid و unpaid (PATCH /orders/{id}/payment)
  Future<void> updatePaymentStatus({
    required int orderId,
    required String paymentStatus, // 'paid' | 'unpaid'
  }) async {
    await _dio.patch(
      '/orders/$orderId/payment',
      data: {'payment_status': paymentStatus},
    );
  }
}
