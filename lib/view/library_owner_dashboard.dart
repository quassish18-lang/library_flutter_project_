import 'package:flutter/material.dart';
import '../models/library_book_item.dart';
import '../models/library_order_model.dart';
import '../widgets/GlowingCircle.dart';
import '../widgets/admin/add_book_form_card.dart';
import '../widgets/admin/admin_sidebar.dart';
import '../widgets/admin/admin_stats_row.dart';
import '../widgets/admin/books_inventory_table.dart';
import '../widgets/admin/library_reports_card.dart';
import '../widgets/admin/orders_management_card.dart';

class LibraryOwnerDashboard extends StatefulWidget {
  const LibraryOwnerDashboard({super.key});

  @override
  State<LibraryOwnerDashboard> createState() => _LibraryOwnerDashboardState();
}

class _LibraryOwnerDashboardState extends State<LibraryOwnerDashboard> {
  int _selectedMenuIndex = 0;

  final List<LibraryBookItem> _books = [
    const LibraryBookItem(
      id: "1",
      title: "Clean Architecture",
      category: "Programming",
      author: "Robert C. Martin",
      availableQuantity: 8,
      price: 18.50,
      description:
          "A craftsman's guide to software structure and clean architectural boundaries.",
    ),
    const LibraryBookItem(
      id: "2",
      title: "Deep Learning",
      category: "AI & ML",
      author: "Ian Goodfellow",
      availableQuantity: 5,
      price: 24.00,
      description:
          "Comprehensive textbook covering neural networks and deep learning foundations.",
    ),
  ];

  final List<LibraryOrderModel> _orders = List.of(sampleLibraryOrders);

  void _handleAddBook(LibraryBookItem book) {
    setState(() {
      _books.insert(0, book);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: Text(
          "\"${book.title}\" added to library inventory!",
          style: const TextStyle(color: Color(0xFF00D1FF)),
        ),
      ),
    );
  }

  void _handleDeleteBook(String id) {
    setState(() {
      _books.removeWhere((item) => item.id == id);
    });
  }

  void _handleOrderStatusChanged(String orderId, OrderStatus newStatus) {
    setState(() {
      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(orderStatus: newStatus);
      }
    });
  }

  void _handlePaymentStatusChanged(String orderId, PaymentStatus newPayment) {
    setState(() {
      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(paymentStatus: newPayment);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 960;

    return Scaffold(
      drawer: isDesktop
          ? null
          : Drawer(
              child: AdminSidebar(
                selectedIndex: _selectedMenuIndex,
                onItemSelected: (index) {
                  setState(() => _selectedMenuIndex = index);
                  Navigator.pop(context);
                },
              ),
            ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(

            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                AdminSidebar(
                  selectedIndex: _selectedMenuIndex,
                  onItemSelected: (index) {
                    setState(() => _selectedMenuIndex = index);
                  },
                ),
              Expanded(
                child: SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1120),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (!isDesktop) ...[
                                  Builder(
                                    builder: (ctx) => IconButton(
                                      icon: const Icon(
                                        Icons.menu_rounded,
                                      ),
                                      onPressed: () =>
                                          Scaffold.of(ctx).openDrawer(),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Library Management Portal",
                                        style: TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Manage books, track orders & payment states, and inspect period reports",
                                        style: TextStyle(
                                          color: Colors.white60,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 22),
                            AdminStatsRow(books: _books),
                            const SizedBox(height: 22),

                            if (_selectedMenuIndex == 0) ...[
                              AddBookFormCard(onAddBook: _handleAddBook),
                              const SizedBox(height: 22),
                              BooksInventoryTable(
                                books: _books,
                                onDeleteBook: _handleDeleteBook,
                              ),
                            ] else if (_selectedMenuIndex == 1) ...[
                              OrdersManagementCard(
                                orders: _orders,
                                onOrderStatusChanged: _handleOrderStatusChanged,
                                onPaymentStatusChanged:
                                    _handlePaymentStatusChanged,
                              ),
                            ] else ...[
                              LibraryReportsCard(orders: _orders),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}