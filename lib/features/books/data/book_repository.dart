import 'package:dio/dio.dart';

import 'models/book_model.dart';
import 'models/category_model.dart';

class PaginatedBooks {
  final List<BookModel> items;
  final int currentPage;
  final int lastPage;
  final int total;

  const PaginatedBooks({
    required this.items,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  bool get hasMore => currentPage < lastPage;
}

class BookRepository {
  final Dio _dio;

  BookRepository(this._dio);

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dio.get('/categories');
    final raw = _extractList(response.data);
    return raw
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<PaginatedBooks> getBooks({
    String? query,
    int? categoryId,
    int page = 1,
    int perPage = 15,
  }) async {
    final params = <String, dynamic>{
      'page': page,
      'per_page': perPage,
      if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
      if (categoryId != null) 'category_id': categoryId,
    };

    final response = await _dio.get('/books', queryParameters: params);
    final body = response.data;
    final data = body is Map<String, dynamic> ? body['data'] : body;

    // يدعم الحالتين: data كمصفوفة مباشرة أو data كـ Pagination Object من Laravel
    if (data is List) {
      final books = data
          .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final meta = body is Map<String, dynamic>
          ? body['meta'] as Map<String, dynamic>?
          : null;
      return PaginatedBooks(
        items: books,
        currentPage: (meta?['current_page'] as num?)?.toInt() ?? page,
        lastPage: (meta?['last_page'] as num?)?.toInt() ?? page,
        total: (meta?['total'] as num?)?.toInt() ?? books.length,
      );
    }

    if (data is Map<String, dynamic>) {
      final list = (data['data'] ?? data['items'] ?? []) as List;
      final books = list
          .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final meta = data['meta'] as Map<String, dynamic>? ?? data;
      return PaginatedBooks(
        items: books,
        currentPage: (meta['current_page'] as num?)?.toInt() ?? page,
        lastPage: (meta['last_page'] as num?)?.toInt() ?? page,
        total: (meta['total'] as num?)?.toInt() ?? books.length,
      );
    }

    return const PaginatedBooks(items: [], currentPage: 1, lastPage: 1, total: 0);
  }

  Future<BookModel> getBookDetails(int bookId) async {
    final response = await _dio.get('/books/$bookId');
    final body = response.data as Map<String, dynamic>;
    final data = (body['data'] ?? body) as Map<String, dynamic>;
    return BookModel.fromJson(data);
  }

  Future<void> addFavorite(int bookId) async {
    await _dio.post('/favorites/$bookId');
  }

  Future<void> removeFavorite(int bookId) async {
    await _dio.delete('/favorites/$bookId');
  }

  List<dynamic> _extractList(dynamic body) {
    if (body is List) return body;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is List) return data;
      if (data is Map<String, dynamic> && data['data'] is List) {
        return data['data'] as List;
      }
    }
    return [];
  }
}