import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/books_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/category_chip.dart';
import 'book_details_screen.dart';

class CategoryBooksScreen extends ConsumerStatefulWidget {
  final int? initialCategoryId;

  const CategoryBooksScreen({super.key, this.initialCategoryId});

  @override
  ConsumerState<CategoryBooksScreen> createState() =>
      _CategoryBooksScreenState();
}

class _CategoryBooksScreenState extends ConsumerState<CategoryBooksScreen> {
  int? _selectedCategoryId;
  int _page = 1;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final categoriesAsync = ref.watch(categoriesProvider);
    final filter = BooksFilter(categoryId: _selectedCategoryId, page: _page);
    final booksAsync = ref.watch(booksProvider(filter));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          l10n.categories,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
      ),
      body: Column(
        children: [
          // شريط اختيار التصنيف
          SizedBox(
            height: 44,
            child: categoriesAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (categories) => ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, index) {
                  if (index == 0) {
                    return CategoryChip(
                      label: l10n.all,
                      isSelected: _selectedCategoryId == null,
                      onTap: () => setState(() {
                        _selectedCategoryId = null;
                        _page = 1;
                      }),
                    );
                  }
                  final cat = categories[index - 1];
                  return CategoryChip(
                    label: cat.localizedName(locale),
                    isSelected: _selectedCategoryId == cat.id,
                    onTap: () => setState(() {
                      _selectedCategoryId = cat.id;
                      _page = 1;
                    }),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          // شبكة الكتب
          Expanded(
            child: booksAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, __) => Center(
                child: TextButton(
                  onPressed: () => ref.invalidate(booksProvider(filter)),
                  child: Text(l10n.errorTapToRetry),
                ),
              ),
              data: (paginated) {
                if (paginated.items.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.noBooksInCategory,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.52,
                        ),
                        itemCount: paginated.items.length,
                        itemBuilder: (_, index) {
                          final book = paginated.items[index];
                          return BookVerticalCard(
                            book: book,
                            width: 110,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    BookDetailsScreen(bookId: book.id),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // أزرار التنقل بين الصفحات عند وجود أكثر من صفحة
                    if (paginated.lastPage > 1)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: _page > 1
                                  ? () => setState(() => _page--)
                                  : null,
                              child: Text(l10n.previous),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text('$_page / ${paginated.lastPage}'),
                            ),
                            OutlinedButton(
                              onPressed: paginated.hasMore
                                  ? () => setState(() => _page++)
                                  : null,
                              child: Text(l10n.next),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}