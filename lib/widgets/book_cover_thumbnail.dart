import 'package:flutter/material.dart';

class BookCoverThumbnail extends StatelessWidget {
  final String coverUrl;
  final double width;
  final double height;

  const BookCoverThumbnail({
    super.key,
    required this.coverUrl,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (coverUrl.isNotEmpty) {
      return Image.network(
        coverUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _fallbackCover(),
      );
    }
    return _fallbackCover();
  }

  Widget _fallbackCover() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF7C5CFF).withOpacity(0.32),
            const Color(0xFF00D1FF).withOpacity(0.20),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.menu_book_rounded,
          size: 36,
        ),
      ),
    );
  }
}