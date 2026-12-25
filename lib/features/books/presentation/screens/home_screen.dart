import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/books_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/category_chip.dart';
import 'book_details_screen.dart';
import 'category_books_screen.dart';
import 'search_screen.dart';

import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../cart/presentation/screens/cart_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = Localizations.localeOf(context).languageCode;
    final selectedCategoryId = ref.watch(selectedHomeCategoryProvider);
    final categoriesAsync = ref.watch(categoriesProvider);
    final booksAsync = ref.watch(
      booksProvider(BooksFilter(categoryId: selectedCategoryId)),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            ref.invalidate(categoriesProvider);
            ref.invalidate(
              booksProvider(BooksFilter(categoryId: selectedCategoryId)),
            );
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              // الترويسة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'مرحباً بك',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'ماذا تقرأ اليوم؟',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  // زر السلة (سيُربط بشاشة السلة في المرحلة 3)
                  Consumer(
  builder: (context, ref, _) {
    final count = ref.watch(cartCountProvider);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.chipBg,
          child: IconButton(
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.primaryDark,
              size: 20,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        ),
        if (count > 0)
          Positioned(
            top: -4,
            right: -4,
            child: CircleAvatar(
              radius: 9,
              backgroundColor: AppColors.primary,
              child: Text(
                '$count',
                style: const TextStyle(
                  color: AppColors.card,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  },
),
                ],
              ),
              const SizedBox(height: 16),

              // حقل البحث (ينقل لشاشة البحث)
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                ),
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.inputBorder),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: AppColors.textSecondary),
                      SizedBox(width: 10),
                      Text(
                        'ابحث باسم الكتاب أو المؤلف أو التصنيف',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // شريط التصنيفات
              SizedBox(
                height: 36,
                child: categoriesAsync.when(
                  loading: () => const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  error: (_, __) => const Text(
                    'تعذر تحميل التصنيفات',
                    style: TextStyle(color: AppColors.badgeDangerText),
                  ),
                  data: (categories) => ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length + 1,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, index) {
                      if (index == 0) {
                        return CategoryChip(
                          label: 'الكل',
                          isSelected: selectedCategoryId == null,
                          onTap: () => ref
                              .read(selectedHomeCategoryProvider.notifier)
                              .state = null,
                        );
                      }
                      final cat = categories[index - 1];
                      return CategoryChip(
                        label: cat.localizedName(locale),
                        isSelected: selectedCategoryId == cat.id,
                        onTap: () => ref
                            .read(selectedHomeCategoryProvider.notifier)
                            .state = cat.id,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // محتوى الكتب
              booksAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.only(top: 48),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.badgeDangerText,
                        size: 36,
                      ),
                      const SizedBox(height: 8),
                      const Text('تعذر تحميل الكتب، تأكد من الاتصال بالسيرفر'),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => ref.invalidate(
                          booksProvider(
                            BooksFilter(categoryId: selectedCategoryId),
                          ),
                        ),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                ),
                data: (paginated) {
                  final books = paginated.items;
                  if (books.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: Center(
                        child: Text(
                          'لا توجد كتب متوفرة حالياً',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // قسم "وصل حديثاً"
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'وصل حديثاً',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CategoryBooksScreen(
                                  initialCategoryId: selectedCategoryId,
                                ),
                              ),
                            ),
                            child: const Text(
                              'عرض الكل',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 215,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: books.length > 8 ? 8 : books.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (_, index) {
                            final book = books[index];
                            return BookVerticalCard(
                              book: book,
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
                      const SizedBox(height: 20),

                      // قسم "جميع الكتب / الأكثر استعارة"
                      const Text(
                        'الأكثر استعارة',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: books.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final book = books[index];
                          return BookHorizontalCard(
                            book: book,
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
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}