import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

enum BorrowOrderStatus {
  preparing,
  sent,
  received,
}

enum BorrowPaymentStatus {
  unpaid,
  paid,
}

class LibraryOrderModel {
  final String id;
  final String studentName;
  final String bookTitle;
  final String location;
  final DateTime orderDate;
  final DateTime returnDate;
  final double amount;
  final BorrowOrderStatus orderStatus;
  final BorrowPaymentStatus paymentStatus;

  const LibraryOrderModel({
    required this.id,
    required this.studentName,
    required this.bookTitle,
    required this.location,
    required this.orderDate,
    required this.returnDate,
    required this.amount,
    required this.orderStatus,
    required this.paymentStatus,
  });
}

final List<LibraryOrderModel> kSampleBorrowOrders = [
  LibraryOrderModel(
    id: 'ORD-101',
    studentName: 'Yara AlDeen',
    bookTitle: 'Clean Architecture',
    location: 'Damascus - Baramkeh',
    orderDate: DateTime(2026, 12, 10),
    returnDate: DateTime(2026, 12, 24),
    amount: 25000,
    orderStatus: BorrowOrderStatus.preparing,
    paymentStatus: BorrowPaymentStatus.unpaid,
  ),
  LibraryOrderModel(
    id: 'ORD-102',
    studentName: 'Yara AlDeen',
    bookTitle: 'Artificial Intelligence: A Modern Approach',
    location: 'Damascus - Mazzeh',
    orderDate: DateTime(2026, 12, 5),
    returnDate: DateTime(2026, 12, 19),
    amount: 35000,
    orderStatus: BorrowOrderStatus.sent,
    paymentStatus: BorrowPaymentStatus.paid,
  ),
  LibraryOrderModel(
    id: 'ORD-103',
    studentName: 'Yara AlDeen',
    bookTitle: 'Flutter Complete Reference',
    location: 'Damascus - Shaalan',
    orderDate: DateTime(2026, 11, 20),
    returnDate: DateTime(2026, 12, 4),
    amount: 22000,
    orderStatus: BorrowOrderStatus.received,
    paymentStatus: BorrowPaymentStatus.paid,
  ),
];

class MyBorrowOrdersScreen extends StatefulWidget {
  final List<LibraryOrderModel> orders;

  const MyBorrowOrdersScreen({super.key, required this.orders});

  @override
  State<MyBorrowOrdersScreen> createState() => _MyBorrowOrdersScreenState();
}

class _MyBorrowOrdersScreenState extends State<MyBorrowOrdersScreen> {
  BorrowOrderStatus? _selectedStatusFilter;

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d/$m/${date.year}';
  }

  String _statusLabel(BorrowOrderStatus status) {
    switch (status) {
      case BorrowOrderStatus.preparing:
        return 'Preparing'.tr;
      case BorrowOrderStatus.sent:
        return 'Sent'.tr;
      case BorrowOrderStatus.received:
        return 'Received'.tr;
    }
  }

  Color _statusColor(BorrowOrderStatus status) {
    switch (status) {
      case BorrowOrderStatus.preparing:
        return AppColors.preparing;
      case BorrowOrderStatus.sent:
        return AppColors.shipped;
      case BorrowOrderStatus.received:
        return AppColors.received;
    }
  }

  IconData _statusIcon(BorrowOrderStatus status) {
    switch (status) {
      case BorrowOrderStatus.preparing:
        return Icons.hourglass_top_rounded;
      case BorrowOrderStatus.sent:
        return Icons.local_shipping_outlined;
      case BorrowOrderStatus.received:
        return Icons.check_circle_outline_rounded;
    }
  }

  List<LibraryOrderModel> get _filteredOrders {
    if (_selectedStatusFilter == null) return widget.orders;
    return widget.orders
        .where((o) => o.orderStatus == _selectedStatusFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final orders = _filteredOrders;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Borrow Orders'.tr,
                style: GoogleFonts.amiri(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Track your book requests and delivery status'.tr,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.muted,
                ),
              ),

              const SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _StatusFilterChip(
                      label: '${'All'.tr} (${widget.orders.length})',
                      isSelected: _selectedStatusFilter == null,
                      activeColor: AppColors.brown,
                      onTap: () =>
                          setState(() => _selectedStatusFilter = null),
                    ),
                    const SizedBox(width: 8),
                    ...BorrowOrderStatus.values.map((st) {
                      return Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: _StatusFilterChip(
                          label: _statusLabel(st),
                          isSelected: _selectedStatusFilter == st,
                          activeColor: _statusColor(st),
                          onTap: () =>
                              setState(() => _selectedStatusFilter = st),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: orders.isEmpty
                    ? SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.55,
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
                                    Icons.receipt_long_rounded,
                                    size: 52,
                                    color: AppColors.tan,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No orders found'.tr,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.darkBrown,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Your requested books and their status will appear here.'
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
                        itemCount: orders.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          final statusColor = _statusColor(order.orderStatus);
                          final isPaid =
                              order.paymentStatus == BorrowPaymentStatus.paid;

                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.paper,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE1D3BA),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      order.id,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withOpacity(0.14),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: statusColor.withOpacity(0.5),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            _statusIcon(order.orderStatus),
                                            size: 14,
                                            color: statusColor,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            _statusLabel(order.orderStatus),
                                            style: TextStyle(
                                              color: statusColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),
                                Text(
                                  order.bookTitle,
                                  style: GoogleFonts.amiri(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.darkBrown,
                                  ),
                                ),

                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: AppColors.tan,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        order.location,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: AppColors.espresso,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.event_available_rounded,
                                          size: 16,
                                          color: AppColors.brown,
                                        ),
                                        const SizedBox(width: 6),
                                        Directionality(
                                          textDirection: TextDirection.ltr,
                                          child: Text(
                                            '${'Return'.tr}:${_formatDate(order.returnDate)}',
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: AppColors.espresso,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isPaid
                                            ? AppColors.received
                                                .withOpacity(0.14)
                                            : AppColors.danger.withOpacity(0.14),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        isPaid ? 'Paid'.tr : 'Unpaid'.tr,
                                        style: TextStyle(
                                          color: isPaid
                                              ? AppColors.received
                                              : AppColors.danger,
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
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

class _StatusFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const _StatusFilterChip({
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      selectedColor: activeColor,
      backgroundColor: AppColors.paper,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.paper : AppColors.darkBrown,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        fontSize: 12.5,
      ),
      side: BorderSide(
        color: isSelected ? activeColor : AppColors.sand,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}