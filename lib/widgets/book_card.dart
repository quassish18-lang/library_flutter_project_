import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/book_model.dart';
import 'book_availability_badge.dart';
import 'book_cover_thumbnail.dart';
import 'package:get/get.dart';
import '../view/borrow_book_screen.dart';

class BookCard extends StatelessWidget {
  final BookModel book;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onBorrow;
  final VoidCallback onTap;

  const BookCard({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onFavorite,
    required this.onBorrow,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 172,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(22)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    BookCoverThumbnail(
                      coverUrl: book.coverUrl,
                      width: double.infinity,
                      height: 122,
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: BookAvailabilityBadge(
                        isAvailable: book.isAvailable,
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B0E1A).withOpacity(0.55),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavorite
                                ? const Color(0xFFFF6B8B)
                                : Colors.white,
                            size: 19,
                          ),
                          onPressed: onFavorite,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(11, 9, 11, 0),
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
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                  child: SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: book.isAvailable
                            ? const LinearGradient(
                                colors: [Color(0xFF7C5CFF), Color(0xFF5A3CF7)],
                              )
                            : null,

                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () => BorrowBookScreen(
                              book: book,
                              onConfirmBorrow: (request) {},
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          book.isAvailable ? "Borrow" : "Borrowed",
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: book.isAvailable
                                ? Colors.white
                                : const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
