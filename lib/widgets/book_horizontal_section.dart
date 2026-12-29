import 'package:flutter/material.dart';
import '../models/book_model.dart';
import 'book_card.dart';

class BookHorizontalSection extends StatelessWidget {
  final String title;
  final List<BookModel> books;
  final List<BookModel> favoriteBooks;
  final Function(BookModel) onFavorite;
  final Function(BookModel) onBorrow;
  final Function(BookModel) onTapBook;

  const BookHorizontalSection({
    super.key,
    required this.title,
    required this.books,
    required this.favoriteBooks,
    required this.onFavorite,
    required this.onBorrow,
    required this.onTapBook,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "${books.length} books",
                style: TextStyle(
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 256,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            itemCount: books.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final book = books[index];
              final isFav = favoriteBooks.any((item) => item.id == book.id);
              return BookCard(
                book: book,
                isFavorite: isFav,
                onFavorite: () => onFavorite(book),
                onBorrow: () => onBorrow(book),
                onTap: () => onTapBook(book),
              );
            },
          ),
        ),
      ],
    );
  }
}