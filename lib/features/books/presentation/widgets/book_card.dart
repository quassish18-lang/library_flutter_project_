import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/book_model.dart';

/// غلاف الكتاب مع صورة افتراضية أنيقة في حال عدم وجود رابط
class BookCover extends StatelessWidget {
  final String? coverUrl;
  final String title;
  final double width;
  final double height;
  final double fontSize;

  const BookCover({
    super.key,
    required this.coverUrl,
    required this.title,
    required this.width,
    required this.height,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        width: width,
        height: height,
        child: coverUrl != null && coverUrl!.isNotEmpty
            ? Image.network(
                coverUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _placeholder(),
                loadingBuilder: (_, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: AppColors.chipBg,
                    alignment: Alignment.center,
                    child: const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                },
              )
            : _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.all(8),
      alignment: AlignmentDirectional.bottomStart,
      child: Text(
        title,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: AppColors.card,
          fontWeight: FontWeight.w700,
          fontSize: fontSize,
          height: 1.25,
        ),
      ),
    );
  }
}

/// بطاقة عمودية (للقائمة الأفقية "وصل حديثاً" وللـ GridView)
class BookVerticalCard extends StatelessWidget {
  final BookModel book;
  final VoidCallback onTap;
  final double width;

  const BookVerticalCard({
    super.key,
    required this.book,
    required this.onTap,
    this.width = 116,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BookCover(
              coverUrl: book.coverUrl,
              title: book.title,
              width: width,
              height: width * 1.45,
            ),
            const SizedBox(height: 6),
            Text(
              book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              book.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// بطاقة أفقية (لقسم "الأكثر استعارة" ونتائج البحث)
class BookHorizontalCard extends StatelessWidget {
  final BookModel book;
  final VoidCallback onTap;

  const BookHorizontalCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final categoryName = book.category?.localizedName(locale);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            BookCover(
              coverUrl: book.coverUrl,
              title: book.title,
              width: 52,
              height: 76,
              fontSize: 10,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    categoryName != null
                        ? '${book.author} · $categoryName'
                        : book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${book.price.toStringAsFixed(0)} ل.س',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: book.isAvailable
                    ? AppColors.badgeSuccessBg
                    : AppColors.badgeDangerBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                book.isAvailable ? 'متوفر' : 'غير متوفر',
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
      ),
    );
  }
}