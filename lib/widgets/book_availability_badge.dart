import 'package:flutter/material.dart';

class BookAvailabilityBadge extends StatelessWidget {
  final bool isAvailable;

  const BookAvailabilityBadge({super.key, required this.isAvailable});

  @override
  Widget build(BuildContext context) {
    final badgeColor =
        isAvailable ? const Color(0xFF00D1FF) : const Color(0xFFFF6B8B);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0E1A).withOpacity(0.75),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: badgeColor.withOpacity(0.65)),
      ),
      child: Text(
        isAvailable ? "Available" : "Borrowed",
        style: TextStyle(
          color: badgeColor,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}