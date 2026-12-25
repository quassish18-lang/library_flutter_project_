import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../books/data/models/book_model.dart';
import '../../data/models/cart_item_model.dart';

class CartNotifier extends Notifier<List<CartItemModel>> {
  @override
  List<CartItemModel> build() => [];

  /// إضافة كتاب للسلة (مع منع تجاوز الكمية المتوفرة)
  /// ترجع false إذا كانت الكمية وصلت للحد الأقصى
  bool addBook(BookModel book) {
    if (!book.isAvailable) return false;

    final index = state.indexWhere((item) => item.book.id == book.id);
    if (index == -1) {
      // افتراضياً نضع تاريخ إرجاع بعد 7 أيام ويمكن للمستخدم تغييره
      final defaultReturn = DateTime.now().add(const Duration(days: 7));
      state = [
        ...state,
        CartItemModel(book: book, quantity: 1, returnDate: defaultReturn),
      ];
      return true;
    }

    final existing = state[index];
    if (existing.quantity >= book.quantity) return false;

    final updated = [...state];
    updated[index] = existing.copyWith(quantity: existing.quantity + 1);
    state = updated;
    return true;
  }

  void incrementQuantity(int bookId) {
    final index = state.indexWhere((item) => item.book.id == bookId);
    if (index == -1) return;

    final item = state[index];
    if (item.quantity >= item.book.quantity) return;

    final updated = [...state];
    updated[index] = item.copyWith(quantity: item.quantity + 1);
    state = updated;
  }

  void decrementQuantity(int bookId) {
    final index = state.indexWhere((item) => item.book.id == bookId);
    if (index == -1) return;

    final item = state[index];
    if (item.quantity <= 1) {
      removeBook(bookId);
      return;
    }

    final updated = [...state];
    updated[index] = item.copyWith(quantity: item.quantity - 1);
    state = updated;
  }

  void setReturnDate(int bookId, DateTime date) {
    final index = state.indexWhere((item) => item.book.id == bookId);
    if (index == -1) return;

    final updated = [...state];
    updated[index] = state[index].copyWith(returnDate: date);
    state = updated;
  }

  void removeBook(int bookId) {
    state = state.where((item) => item.book.id != bookId).toList();
  }

  void clear() {
    state = [];
  }
}

final cartProvider =
    NotifierProvider<CartNotifier, List<CartItemModel>>(CartNotifier.new);

/// مجموع عدد النسخ في السلة (لشارة أيقونة السلة)
final cartCountProvider = Provider<int>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0, (sum, item) => sum + item.quantity);
});

/// المجموع الكلي للسعر
final cartTotalProvider = Provider<double>((ref) {
  final items = ref.watch(cartProvider);
  return items.fold(0.0, (sum, item) => sum + item.subtotal);
});