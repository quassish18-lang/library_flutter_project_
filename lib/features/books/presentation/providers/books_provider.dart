import 'package:flutter_riverpod/flutter_riverpod.dart';

// عدّل هذا المسار حسب مكان dioProvider الذي أنشأه Flutter 1
import '../../../../core/network/dio_provider.dart';
import '../../data/book_repository.dart';
import '../../data/models/book_model.dart';
import '../../data/models/category_model.dart';

class BooksFilter {
  final String? query;
  final int? categoryId;
  final int page;

  const BooksFilter({
    this.query,
    this.categoryId,
    this.page = 1,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BooksFilter &&
          other.query == query &&
          other.categoryId == categoryId &&
          other.page == page;

  @override
  int get hashCode => Object.hash(query, categoryId, page);
}

final bookRepositoryProvider = Provider<BookRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return BookRepository(dio);
});

/// قائمة التصنيفات (للـ Home وشاشة التصنيفات)
final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  return ref.read(bookRepositoryProvider).getCategories();
});

/// التصنيف المختار حالياً في الشاشة الرئيسية (null = الكل)
final selectedHomeCategoryProvider = StateProvider<int?>((ref) => null);

/// جلب الكتب حسب الفلتر (بحث / تصنيف / صفحة)
final booksProvider =
    FutureProvider.autoDispose.family<PaginatedBooks, BooksFilter>(
  (ref, filter) async {
    return ref.read(bookRepositoryProvider).getBooks(
          query: filter.query,
          categoryId: filter.categoryId,
          page: filter.page,
        );
  },
);

/// تفاصيل كتاب محدد
final bookDetailsProvider =
    FutureProvider.autoDispose.family<BookModel, int>((ref, bookId) async {
  return ref.read(bookRepositoryProvider).getBookDetails(bookId);
});

/// تبديل حالة المفضلة لكتاب مع تحديث تفاصيله
final toggleFavoriteProvider = Provider<Future<bool> Function(BookModel)>((ref) {
  return (BookModel book) async {
    final repo = ref.read(bookRepositoryProvider);
    if (book.isFavorite) {
      await repo.removeFavorite(book.id);
    } else {
      await repo.addFavorite(book.id);
    }
    ref.invalidate(bookDetailsProvider(book.id));
    return !book.isFavorite;
  };
});