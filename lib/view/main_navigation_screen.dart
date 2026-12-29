import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/app_colors.dart';
import 'browse_books_screen.dart';
import 'favorite_books_screen.dart';
import 'my_borrow_orders_screen.dart';
import 'ProfileScreen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<BookItem> _favoriteBooks = [];
  final List<LibraryOrderModel> _userOrders = List.of(kSampleBorrowOrders);

  void _toggleFavorite(BookItem book) {
    setState(() {
      final exists = _favoriteBooks.any((item) => item.id == book.id);
      if (exists) {
        _favoriteBooks.removeWhere((item) => item.id == book.id);
      } else {
        _favoriteBooks.add(book);
      }
    });
  }

  void _addNewBorrowOrder(BookItem book) {
    setState(() {
      _userOrders.insert(
        0,
        LibraryOrderModel(
          id: 'ORD-${100 + _userOrders.length + 1}',
          studentName: 'Current User',
          bookTitle: book.title,
          location: 'Damascus',
          orderDate: DateTime.now(),
          returnDate: DateTime.now().add(const Duration(days: 14)),
          amount: book.price,
          orderStatus: BorrowOrderStatus.preparing,
          paymentStatus: BorrowPaymentStatus.unpaid,
        ),
      );
    });

    Get.snackbar(
      'Borrow Request'.tr,
      '${book.title} - ${'Preparing'.tr}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.paper,
      colorText: AppColors.darkBrown,
      margin: const EdgeInsets.all(16),
      borderColor: AppColors.sand,
      borderWidth: 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BrowseBooksScreen(
        favoriteBooks: _favoriteBooks,
        onAddFavorite: _toggleFavorite,
        onBorrowBook: _addNewBorrowOrder,
      ),
      FavoriteBooksScreen(
        favoriteBooks: _favoriteBooks,
        onRemoveFavorite: _toggleFavorite,
        onBorrowBook: _addNewBorrowOrder,
      ),
      MyBorrowOrdersScreen(
        orders: _userOrders,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.paper,
          border: Border(
            top: BorderSide(color: Color(0xFFE1D3BA)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (int index) {
            setState(() => _selectedIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.paper,
          selectedItemColor: AppColors.brown,
          unselectedItemColor: AppColors.muted,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home_rounded),
              label: 'Browse Books'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite_border_rounded),
              activeIcon: const Icon(Icons.favorite_rounded),
              label: 'Favorites'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.receipt_long_outlined),
              activeIcon: const Icon(Icons.receipt_long_rounded),
              label: 'My Orders'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline_rounded),
              activeIcon: const Icon(Icons.person_rounded),
              label: 'My Profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}