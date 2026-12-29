import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../books/data/models/book_model.dart';
import '../../../books/presentation/providers/books_provider.dart';

class BooksManagementScreen extends ConsumerStatefulWidget {
  const BooksManagementScreen({super.key});

  @override
  ConsumerState<BooksManagementScreen> createState() =>
      _BooksManagementScreenState();
}

class _BooksManagementScreenState extends ConsumerState<BooksManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // جلب الكتب من نفس Provider الشباب مع دعم البحث
    final booksAsync = ref.watch(
      booksProvider(BooksFilter(query: _searchQuery)),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: const Text(
          'إدارة الكتب',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.card,
        onPressed: () {
          // الخطوة الجاية: نفتح شاشة AddEditBookScreen لإضافة كتاب جديد
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // شريط البحث باسم الكتاب أو المؤلف
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'ابحث باسم الكتاب أو المؤلف',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.inputBorder),
                ),
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value.trim());
              },
            ),
            const SizedBox(height: 16),

            // عرض قائمة الكتب حسب حالة Riverpod
            Expanded(
              child: booksAsync.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
                error: (error, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'تعذّر تحميل الكتب حالياً',
                        style: TextStyle(color: AppColors.badgeDangerText),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => ref.invalidate(booksProvider),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                ),
                data: (paginated) {
                  final books = paginated.items;
                  if (books.isEmpty) {
                    return const Center(
                      child: Text(
                        'لا توجد كتب مطابقة',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: books.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      return _buildBookCard(books[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookCard(BookModel book) {
    // تحديد لون ونص شارة المخزون حسب الكمية
    Color badgeBg = AppColors.badgeSuccessBg;
    Color badgeFg = AppColors.badgeSuccessText;
    String stockText = 'متوفر: ${book.quantity}';

    if (book.quantity == 0) {
      badgeBg = AppColors.badgeDangerBg;
      badgeFg = AppColors.badgeDangerText;
      stockText = 'نفد';
    } else if (book.quantity <= 3) {
      badgeBg = AppColors.badgePreparingBg;
      badgeFg = AppColors.badgePreparingText;
      stockText = 'قليل: ${book.quantity}';
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${book.author} · ${book.price.toStringAsFixed(0)} ل.س',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    stockText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: badgeFg,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.primaryDark),
            onPressed: () {
              // الخطوة الجاية: فتح AddEditBookScreen مع تمرير book للتعديل
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.badgeDangerText,
            ),
            onPressed: () {
              // الخطوة الجاية: ربط الحذف عبر owner_repository.dart
            },
          ),
        ],
      ),
    );
  }
}
