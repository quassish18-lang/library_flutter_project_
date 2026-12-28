import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../data/models/book_model.dart';
import '../providers/books_provider.dart';
import '../widgets/book_card.dart';

class BookDetailsScreen extends ConsumerStatefulWidget {
  final int bookId;

  const BookDetailsScreen({super.key, required this.bookId});

  @override
  ConsumerState<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends ConsumerState<BookDetailsScreen> {
  bool _isFavoriteLoading = false;
  bool _expandedDescription = false;

  Future<void> _handleToggleFavorite(BookModel book) async {
    if (_isFavoriteLoading) return;
    setState(() => _isFavoriteLoading = true);
    try {
      final isNowFav = await ref.read(toggleFavoriteProvider)(book);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isNowFav ? l10n.addedToFavorites : l10n.removedFromFavorites,
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.failedUpdateFavorites)),
      );
    } finally {
      if (mounted) setState(() => _isFavoriteLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;
    final bookAsync = ref.watch(bookDetailsProvider(widget.bookId));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: bookAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (_, __) => SafeArea(
          child: Column(
            children: [
              const Align(
                alignment: AlignmentDirectional.centerStart,
                child: BackButton(color: AppColors.primaryDark),
              ),
              const Spacer(),
              Text(l10n.failedLoadBookDetails),
              TextButton(
                onPressed: () =>
                    ref.invalidate(bookDetailsProvider(widget.bookId)),
                child: Text(l10n.retry),
              ),
              const Spacer(),
            ],
          ),
        ),
        data: (book) {
          final categoryName = book.category?.localizedName(locale);

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // قسم الغلاف العلوي
                      Container(
                        width: double.infinity,
                        color: AppColors.chipBg,
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top + 8,
                          bottom: 28,
                        ),
                        child: Column(
                          children: [
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: AppColors.primaryDark,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.primaryDark,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: BookCover(
                                coverUrl: book.coverUrl,
                                title: book.title,
                                width: 150,
                                height: 225,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // تفاصيل الكتاب
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        book.title,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        book.author,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // زر المفضلة
                                InkWell(
                                  borderRadius: BorderRadius.circular(999),
                                  onTap: () => _handleToggleFavorite(book),
                                  child: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: AppColors.card,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.inputBorder,
                                      ),
                                    ),
                                    child: _isFavoriteLoading
                                        ? const Padding(
                                            padding: EdgeInsets.all(12),
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: AppColors.primary,
                                            ),
                                          )
                                        : Icon(
                                            book.isFavorite
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: AppColors.primary,
                                            size: 22,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),

                            // التصنيف وحالة التوفر
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                if (categoryName != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.chipBg,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      categoryName,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                  ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: book.isAvailable
                                        ? AppColors.badgeSuccessBg
                                        : AppColors.badgeDangerBg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    book.isAvailable
                                        ? l10n.availableCopies(book.quantity)
                                        : l10n.outOfStock,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: book.isAvailable
                                          ? AppColors.badgeSuccessText
                                          : AppColors.badgeDangerText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // نبذة عن الكتاب
                            Text(
                              l10n.aboutBook,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              book.description.isNotEmpty
                                  ? book.description
                                  : l10n.noBookDescription,
                              maxLines: _expandedDescription ? null : 4,
                              overflow: _expandedDescription
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.75,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            if (book.description.length > 140)
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                onPressed: () => setState(
                                  () => _expandedDescription =
                                      !_expandedDescription,
                                ),
                                child: Text(
                                  _expandedDescription
                                      ? l10n.showLess
                                      : l10n.showMore,
                                  style:
                                      const TextStyle(color: AppColors.primary),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // الشريط السفلي (السعر + زر أضف إلى السلة)
              Container(
                padding: EdgeInsets.fromLTRB(
                  20,
                  14,
                  20,
                  MediaQuery.of(context).padding.bottom + 14,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.price,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${book.price.toStringAsFixed(0)} ${l10n.currencySyp}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.card,
                            disabledBackgroundColor: AppColors.inputBorder,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 0,
                          ),
                          onPressed: book.isAvailable
                              ? () {
                                  final added = ref
                                      .read(cartProvider.notifier)
                                      .addBook(book);
                                  final messenger =
                                      ScaffoldMessenger.of(context);
                                  messenger.clearSnackBars();

                                  final controller = messenger.showSnackBar(
                                    SnackBar(
                                      duration: const Duration(seconds: 3),
                                      behavior: SnackBarBehavior.floating,
                                      content: Text(
                                        added
                                            ? l10n.addedBookToCart(book.title)
                                            : l10n.maxAvailableQuantityReached,
                                      ),
                                      action: added
                                          ? SnackBarAction(
                                              label: l10n.viewCart,
                                              onPressed: () {
                                                messenger.hideCurrentSnackBar();
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        const CartScreen(),
                                                  ),
                                                );
                                              },
                                            )
                                          : null,
                                    ),
                                  );

                                  // يضمن اختفاء الإشعار تلقائياً بعد 3 ثوانٍ حتى مع وجود زر action
                                  var closed = false;
                                  controller.closed
                                      .whenComplete(() => closed = true);
                                  Future.delayed(const Duration(seconds: 3), () {
                                    if (!closed) {
                                      try {
                                        controller.close();
                                      } catch (_) {}
                                    }
                                  });
                                }
                              : null,
                          child: Text(
                            book.isAvailable
                                ? l10n.addToCart
                                : l10n.unavailable,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}