import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import 'browse_books_screen.dart';



class BookCoverAssetWidget extends StatelessWidget {
  final String assetPath;
  final String fallbackTitle;
  final double width;
  final double height;

  const BookCoverAssetWidget({
    super.key,
    required this.assetPath,
    required this.fallbackTitle,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.sand),
        ),
        child: Image.asset(
          assetPath,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            return Container(
              padding: const EdgeInsets.all(8),
              alignment: AlignmentDirectional.bottomStart,
              color: AppColors.beige,
              child: Text(
                fallbackTitle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.amiri(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                  height: 1.15,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class FavoriteBooksScreen extends StatelessWidget {
  final List<BookItem> favoriteBooks;
  final ValueChanged<BookItem> onRemoveFavorite;
  final ValueChanged<BookItem>? onBorrowBook;

  const FavoriteBooksScreen({
    super.key,
    required this.favoriteBooks,
    required this.onRemoveFavorite,
    this.onBorrowBook,
  });

  Widget _buildCover(BookItem book) {
    return Container(
      width: 72,
      height: 102,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.sand),
      ),
      alignment: AlignmentDirectional.bottomStart,
      child: Text(
        book.title,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.amiri(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.darkBrown,
          height: 1.15,
        ),
      ),
    );
  }

  Widget _buildAvailabilityBadge(bool isAvailable) {
    final Color fgColor = isAvailable ? AppColors.received : AppColors.danger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: fgColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        isAvailable ? 'Available'.tr : 'Unavailable'.tr,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: fgColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Favorite Books'.tr,
                          style: GoogleFonts.amiri(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkBrown,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Books you saved to read or borrow later'.tr,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.paper,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.sand),
                    ),
                    child: Text(
                      '${favoriteBooks.length} ${'saved'.tr}',
                      style: const TextStyle(
                        color: AppColors.brown,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: favoriteBooks.isEmpty
                    ? SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.6,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.paper,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFE1D3BA),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.favorite_border_rounded,
                                    size: 52,
                                    color: AppColors.tan,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No favorite books yet'.tr,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.darkBrown,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Tap the heart icon on any book to save it here.'
                                        .tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: favoriteBooks.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final book = favoriteBooks[index];
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.paper,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE1D3BA),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildCover(book),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildAvailabilityBadge(
                                        book.isAvailable,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        book.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.espresso,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        book.author,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 38,
                                        child: ElevatedButton(
                                          onPressed: book.isAvailable
                                              ? () {
                                                  onBorrowBook?.call(book);
                                                  Get.snackbar(
                                                    'Borrow Request'.tr,
                                                    book.title,
                                                    snackPosition:
                                                        SnackPosition.BOTTOM,
                                                    backgroundColor:
                                                        AppColors.paper,
                                                    colorText:
                                                        AppColors.darkBrown,
                                                    margin:
                                                        const EdgeInsets.all(
                                                      16,
                                                    ),
                                                    borderColor: AppColors.sand,
                                                    borderWidth: 1,
                                                  );
                                                }
                                              : null,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.brown,
                                            disabledBackgroundColor:
                                                AppColors.sand,
                                            foregroundColor: AppColors.paper,
                                            elevation: 0,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          child: Text(
                                            book.isAvailable
                                                ? 'Borrow Now'.tr
                                                : 'Unavailable'.tr,
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Remove from favorites'.tr,
                                  icon: const Icon(
                                    Icons.favorite_rounded,
                                    color: AppColors.danger,
                                    size: 24,
                                  ),
                                  onPressed: () => onRemoveFavorite(book),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}