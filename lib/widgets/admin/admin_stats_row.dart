import 'dart:ui';
import 'package:flutter/material.dart';
import '../../models/library_book_item.dart';

class AdminStatsRow extends StatelessWidget {
  final List<LibraryBookItem> books;

  const AdminStatsRow({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    final totalTitles = books.length;
    final totalCopies = books.fold<int>(
      0,
      (sum, item) => sum + item.availableQuantity,
    );
    final totalCategories = books.map((b) => b.category).toSet().length;

    final stats = [
      (
        title: "Total Book Titles",
        value: "$totalTitles",
        icon: Icons.menu_book_rounded,
        accent: const Color(0xFF7C5CFF),
      ),
      (
        title: "Available Copies",
        value: "$totalCopies",
        icon: Icons.inventory_rounded,
        accent: const Color(0xFF00D1FF),
      ),
      (
        title: "Active Categories",
        value: "$totalCategories",
        icon: Icons.category_rounded,
        accent: const Color(0xFF9E8BFF),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 720;
        if (isNarrow) {
          return Column(
            children: stats
                .map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _StatCard(
                      title: s.title,
                      value: s.value,
                      icon: s.icon,
                      accent: s.accent,
                    ),
                  ),
                )
                .toList(),
          );
        }

        return Row(
          children: [
            for (int i = 0; i < stats.length; i++) ...[
              Expanded(
                child: _StatCard(
                  title: stats[i].title,
                  value: stats[i].value,
                  icon: stats[i].icon,
                  accent: stats[i].accent,
                ),
              ),
              if (i < stats.length - 1) const SizedBox(width: 16),
            ],
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color accent;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withOpacity(0.45)),
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}