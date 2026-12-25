import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../books/presentation/widgets/category_chip.dart';
import '../../data/models/order_model.dart';
import '../providers/orders_provider.dart';
import '../widgets/order_status_badge.dart';
import 'archive_screen.dart';
import 'order_details_screen.dart';

class MyOrdersScreen extends ConsumerStatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  ConsumerState<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends ConsumerState<MyOrdersScreen> {
  int _page = 1;

  static const _statusFilters = <({String? value, String label})>[
    (value: null, label: 'الكل'),
    (value: 'preparing', label: 'قيد التحضير'),
    (value: 'shipped', label: 'تم الإرسال'),
    (value: 'received', label: 'مستلمة'),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedStatus = ref.watch(selectedOrderStatusProvider);
    final filter = OrdersFilter(status: selectedStatus, page: _page);
    final ordersAsync = ref.watch(ordersProvider(filter));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        title: const Text(
          'طلباتي',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ArchiveScreen()),
            ),
            icon: const Icon(
              Icons.archive_outlined,
              size: 18,
              color: AppColors.primary,
            ),
            label: const Text(
              'الأرشيف',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // شريط الفلترة بالحالة
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _statusFilters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final item = _statusFilters[index];
                return CategoryChip(
                  label: item.label,
                  isSelected: selectedStatus == item.value,
                  onTap: () {
                    ref.read(selectedOrderStatusProvider.notifier).state =
                        item.value;
                    setState(() => _page = 1);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // قائمة الطلبات
          Expanded(
            child: ordersAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, __) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: AppColors.badgeDangerText,
                      size: 36,
                    ),
                    const SizedBox(height: 8),
                    const Text('تعذر تحميل الطلبات'),
                    TextButton(
                      onPressed: () => ref.invalidate(ordersProvider(filter)),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
              data: (paginated) {
                if (paginated.items.isEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async =>
                        ref.invalidate(ordersProvider(filter)),
                    child: ListView(
                      children: const [
                        SizedBox(height: 120),
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 60,
                          color: AppColors.inputBorder,
                        ),
                        SizedBox(height: 12),
                        Center(
                          child: Text(
                            'لا توجد طلبات ضمن هذه الحالة',
                            style: TextStyle(
                              fontSize: 15,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: RefreshIndicator(
                        color: AppColors.primary,
                        onRefresh: () async =>
                            ref.invalidate(ordersProvider(filter)),
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          itemCount: paginated.items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, index) {
                            final order = paginated.items[index];
                            return _OrderCard(
                              order: order,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      OrderDetailsScreen(orderId: order.id),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    if (paginated.lastPage > 1)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: _page > 1
                                  ? () => setState(() => _page--)
                                  : null,
                              child: const Text('السابق'),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text('$_page / ${paginated.lastPage}'),
                            ),
                            OutlinedButton(
                              onPressed: paginated.hasMore
                                  ? () => setState(() => _page++)
                                  : null,
                              child: const Text('التالي'),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onTap;

  const _OrderCard({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final count = order.totalBooksCount;
    final booksText = count == 1 ? 'كتاب واحد' : '$count كتب';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'طلب #${order.id}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                OrderStatusBadge(
                  status: order.status,
                  label: order.statusLabel,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$booksText · ${order.totalPrice.toStringAsFixed(0)} ل.س',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                PaymentStatusBadge(
                  isPaid: order.isPaid,
                  label: order.paymentStatusLabel,
                ),
              ],
            ),
            if (order.formattedCreatedAt.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    order.formattedCreatedAt,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'عرض التفاصيل',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}