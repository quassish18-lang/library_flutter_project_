import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../core/localization/locale_controller.dart';
import 'borrow_book_screen.dart';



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

class BookItem {
  final int id;
  final String title;
  final String author;
  final String category;
  final int quantity;
  final double price;
  final String description;
  final String coverAsset;
  final String? coverUrl;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.quantity,
    required this.price,
    required this.description,
    required this.coverAsset,
    this.coverUrl,
  });

  bool get isAvailable => quantity > 0;
}

const List<BookItem> kSampleBooks = [
  BookItem(
    id: 1,
    title: 'Clean Architecture',
    author: 'Robert C. Martin',
    category: 'Programming',
    quantity: 4,
    price: 25000,
    description:
        'A practical guide to structuring maintainable software systems with clear separation of concerns.',
    coverAsset: 'assets/images/Arch.jpg',
  ),
  BookItem(
    id: 2,
    title: 'Artificial Intelligence: A Modern Approach',
    author: 'Stuart Russell & Peter Norvig',
    category: 'AI & ML',
    quantity: 2,
    price: 35000,
    description:
        'Comprehensive reference covering search algorithms, reasoning, machine learning, and intelligent agents.',
    coverAsset: 'assets/images/Arch.jpg',
  ),
  BookItem(
    id: 3,
    title: 'Atomic Habits',
    author: 'James Clear',
    category: 'Self Growth',
    quantity: 0,
    price: 18000,
    description:
        'An actionable framework for building good habits, breaking bad ones, and improving daily routines.',
    coverAsset: 'assets/images/Arch.jpg',
  ),
  BookItem(
    id: 4,
    title: 'Flutter Complete Reference',
    author: 'Alberto Miola',
    category: 'Programming',
    quantity: 5,
    price: 22000,
    description:
        'Detailed walkthrough of Flutter widgets, layouts, state management, and cross-platform apps.',
    coverAsset: 'assets/images/Arch.jpg',
  ),
];

class BrowseBooksScreen extends StatefulWidget {
  final void Function(BookItem book)? onAddFavorite;
  final void Function(BookItem book)? onBorrowBook;
  final List<BookItem> favoriteBooks;

  const BrowseBooksScreen({
    super.key,
    this.onAddFavorite,
    this.onBorrowBook,
    this.favoriteBooks = const [],
  });

  @override
  State<BrowseBooksScreen> createState() => _BrowseBooksScreenState();
}

class _BrowseBooksScreenState extends State<BrowseBooksScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _onlyAvailable = false;
  late List<BookItem> _favorites;

  final List<String> _categories = [
    'All',
    'Programming',
    'AI & ML',
    'Self Growth',
  ];

  @override
  void initState() {
    super.initState();
    _favorites = List<BookItem>.from(widget.favoriteBooks);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BookItem> get _filteredBooks {
    return kSampleBooks.where((book) {
      final matchesCategory =
          _selectedCategory == 'All' || book.category == _selectedCategory;
      final matchesAvailability = !_onlyAvailable || book.isAvailable;
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query) ||
          book.category.toLowerCase().contains(query);
      return matchesCategory && matchesAvailability && matchesQuery;
    }).toList();
  }

  bool _isFavorite(BookItem book) {
    return _favorites.any((item) => item.id == book.id);
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = 'All';
      _onlyAvailable = false;
    });
  }

  void _handleFavoriteToggle(BookItem book) {
    setState(() {
      if (_isFavorite(book)) {
        _favorites.removeWhere((item) => item.id == book.id);
      } else {
        _favorites.add(book);
      }
    });
    widget.onAddFavorite?.call(book);

    Get.snackbar(
      'Favorites'.tr,
      '${'Updated favorites for'.tr} "${book.title}"',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.paper,
      colorText: AppColors.espresso,
      margin: const EdgeInsets.all(16),
      borderColor: AppColors.sand,
      borderWidth: 1,
    );
  }

  void _handleBorrow(BookItem book) {
    if (!book.isAvailable) {
      Get.snackbar(
        'Unavailable'.tr,
        'This book is currently borrowed.'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.paper,
        colorText: AppColors.danger,
        margin: const EdgeInsets.all(16),
        borderColor: AppColors.danger,
        borderWidth: 1,
      );
      return;
    }

    widget.onBorrowBook?.call(book);
    Get.snackbar(
      'Borrow Request'.tr,
      '${book.title} - ${'Ready to Borrow'.tr}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.paper,
      colorText: AppColors.darkBrown,
      margin: const EdgeInsets.all(16),
      borderColor: AppColors.sand,
      borderWidth: 1,
    );
  }

  void _showBookDetails(BookItem book) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.paper,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        side: BorderSide(color: AppColors.sand),
      ),
      builder: (_) {
        final fav = _isFavorite(book);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.sand,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBookCover(book, width: 84, height: 126),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: GoogleFonts.amiri(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkBrown,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _buildBadge(
                              text: book.category.tr,
                              bgColor: AppColors.beige,
                              fgColor: AppColors.darkBrown,
                            ),
                            _buildBadge(
                              text: book.isAvailable
                                  ? '${'Available'.tr}: ${book.quantity}'
                                  : 'Unavailable'.tr,
                              bgColor: book.isAvailable
                                  ? AppColors.received.withOpacity(0.14)
                                  : AppColors.danger.withOpacity(0.14),
                              fgColor: book.isAvailable
                                  ? AppColors.received
                                  : AppColors.danger,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${book.price.toStringAsFixed(0)} ${'SYP'.tr}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brown,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _handleFavoriteToggle(book);
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      fav
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: fav ? AppColors.danger : AppColors.muted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Book Description'.tr,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                book.description,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.55,
                  color: AppColors.espresso,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: book.isAvailable
                      ? () {
                          Navigator.pop(context);
                          _handleBorrow(book);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brown,
                    foregroundColor: AppColors.paper,
                    disabledBackgroundColor: AppColors.sand,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Borrow Book'.tr,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadge({
    required String text,
    required Color bgColor,
    required Color fgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fgColor,
        ),
      ),
    );
  }

  Widget _buildBookCover(
    BookItem book, {
    required double width,
    required double height,
  }) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(8),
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
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.darkBrown,
          height: 1.2,
        ),
      ),
    );
  }

  Widget _buildBookCard(BookItem book) {
    final bool fav = _isFavorite(book);
    return GestureDetector(
      onTap: () => _showBookDetails(book),
      child: Container(
        width: 156,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE1D3BA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _buildBookCover(book, width: double.infinity, height: 174),
                PositionedDirectional(
                  top: 6,
                  end: 6,
                  child: InkWell(
                    onTap: () => _handleFavoriteToggle(book),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.sand),
                      ),
                      child: Icon(
                        fav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 16,
                        color: fav ? AppColors.danger : AppColors.muted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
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
                fontSize: 12,
                color: AppColors.muted,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${book.price.toStringAsFixed(0)} ${'SYP'.tr}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brown,
                  ),
                ),
                Text(
                  book.isAvailable ? 'Available'.tr : 'Unavailable'.tr,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: book.isAvailable
                        ? AppColors.received
                        : AppColors.danger,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalSection({
    required String title,
    required List<BookItem> books,
  }) {
    if (books.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            style: GoogleFonts.amiri(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.darkBrown,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 266,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: books.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, index) => _buildBookCard(books[index]),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final books = _filteredBooks;
    final availableBooks = books.where((b) => b.isAvailable).toList();
    final programmingBooks =
        books.where((b) => b.category == 'Programming').toList();
    final MyLocaleController controllerLang = Get.find();

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome'.tr,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.muted,
                          ),
                        ),
                        Text(
                          'Browse Books'.tr,
                          style: GoogleFonts.amiri(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkBrown,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                    OutlinedButton.icon(
                      onPressed: controllerLang.toggleLang,
                      icon: const Icon(Icons.language_rounded, size: 18),
                      label: Obx(
                        () => Text(
                          controllerLang.isArabic ? 'EN' : 'AR',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.darkBrown,
                        backgroundColor: AppColors.paper,
                        side: const BorderSide(color: AppColors.sand),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: InputDecoration(
                        hintText:
                            'Search by book title or author...'.tr,
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: AppColors.muted,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.tan,
                        ),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(
                                  Icons.close_rounded,
                                  color: AppColors.muted,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: AppColors.paper,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: AppColors.sand),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: AppColors.brown,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ..._categories.map((category) {
                            final isSelected = _selectedCategory == category;
                            return Padding(
                              padding: const EdgeInsetsDirectional.only(end: 8),
                              child: ChoiceChip(
                                label: Text(category.tr),
                                selected: isSelected,
                                onSelected: (_) {
                                  setState(() => _selectedCategory = category);
                                },
                                selectedColor: AppColors.brown,
                                backgroundColor: AppColors.beige,
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? AppColors.paper
                                      : AppColors.darkBrown,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                                side: BorderSide(
                                  color: isSelected
                                      ? AppColors.brown
                                      : AppColors.sand,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            );
                          }),
                          FilterChip(
                            label: Text('Available Only'.tr),
                            selected: _onlyAvailable,
                            onSelected: (val) {
                              setState(() => _onlyAvailable = val);
                            },
                            selectedColor: AppColors.beige,
                            backgroundColor: AppColors.paper,
                            checkmarkColor: AppColors.darkBrown,
                            labelStyle: TextStyle(
                              color: _onlyAvailable
                                  ? AppColors.darkBrown
                                  : AppColors.muted,
                              fontWeight: FontWeight.w600,
                            ),
                            side: BorderSide(
                              color: _onlyAvailable
                                  ? AppColors.brown
                                  : AppColors.sand,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (_searchQuery.isNotEmpty ||
                        _selectedCategory != 'All' ||
                        _onlyAvailable) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton.icon(
                          onPressed: _resetFilters,
                          icon: const Icon(
                            Icons.refresh_rounded,
                            size: 18,
                            color: AppColors.brown,
                          ),
                          label: Text(
                            'Reset'.tr,
                            style: const TextStyle(
                              color: AppColors.brown,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 16),

              if (books.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 48,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.paper,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE1D3BA)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.menu_book_rounded,
                            size: 46,
                            color: AppColors.tan,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching books found'.tr,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.darkBrown,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try changing your search or resetting filters.'.tr,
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
                )
              else ...[
                _buildHorizontalSection(
                  title: 'All Books'.tr,
                  books: books,
                ),
                const SizedBox(height: 20),
                _buildHorizontalSection(
                  title: 'Ready to Borrow'.tr,
                  books: availableBooks,
                ),
                if (availableBooks.isNotEmpty) const SizedBox(height: 20),
                _buildHorizontalSection(
                  title: 'Programming Picks'.tr,
                  books: programmingBooks,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
