import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../books/data/models/book_model.dart';
import '../../../books/presentation/providers/books_provider.dart';
import '../providers/owner_provider.dart';
import 'add_edit_book_screen.dart';

class BooksManagementScreen extends ConsumerStatefulWidget {
  const BooksManagementScreen({super.key});

  @override
  ConsumerState<BooksManagementScreen> createState() =>
      _BooksManagementScreenState();
}

class _BooksManagementScreenState extends ConsumerState<BooksManagementScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(BookModel book) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(
          'حذف الكتاب',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Text(
          'هل أنت متأكد من حذف "${book.title}"؟',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.badgeDangerText,
            ),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await ref.read(ownerRepositoryProvider).deleteBook(book.id);
      ref.invalidate(booksProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تم حذف الكتاب بنجاح')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تعذّر حذف الكتاب')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(
      booksProvider(
        BooksFilter(query: _searchQuery.isEmpty ? null : _searchQuery),
      ),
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
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditBookScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value.trim()),
              decoration: InputDecoration(
                hintText: 'ابحث باسم الكتاب أو المؤلف...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                filled: true,
                fillColor: AppColors.card,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.inputBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.inputBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
          ),
          Expanded(
            child: booksAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, __) => Center(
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
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 80),
                  itemCount: books.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => _buildBookCard(books[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookCard(BookModel book) {
    final String stockLabel;
    final Color stockBg;
    final Color stockFg;

    if (book.quantity <= 0) {
      stockLabel = 'نفد';
      stockBg = AppColors.badgeDangerBg;
      stockFg = AppColors.badgeDangerText;
    } else if (book.quantity <= 3) {
      stockLabel = 'قليل (${book.quantity})';
      stockBg = AppColors.badgePreparingBg;
      stockFg = AppColors.badgePreparingText;
    } else {
      stockLabel = 'متوفر (${book.quantity})';
      stockBg = AppColors.badgeSuccessBg;
      stockFg = AppColors.badgeSuccessText;
    }

    return Container(
      padding: const EdgeInsets.all(14),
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
                    color: stockBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    stockLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: stockFg,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'تعديل',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditBookScreen(book: book),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined, color: AppColors.primaryDark),
          ),
          IconButton(
            tooltip: 'حذف',
            onPressed: () => _confirmDelete(book),
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.badgeDangerText,
            ),
          ),
        ],
      ),
    );
  }
}
