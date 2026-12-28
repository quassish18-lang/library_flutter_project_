import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selectedStatus = ref.watch(selectedOrderStatusProvider);
    final filter = OrdersFilter(status: selectedStatus, page: _page);
    final ordersAsync = ref.watch(ordersProvider(filter));

    final statusFilters = <({String? value, String label})>[
      (value: null, label: l10n.all),
      (value: 'preparing', label: l10n.preparing),
      (value: 'shipped', label: l10n.shipped),
      (value: 'received', label: l10n.received),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        title: Text(
          l10n.myOrders,
          style: const TextStyle(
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
            label: Text(
              l10n.archive,
              style: const TextStyle(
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
              itemCount: statusFilters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final item = statusFilters[index];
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
                    Text(l10n.failedLoadOrders),
                    TextButton(
                      onPressed: () => ref.invalidate(ordersProvider(filter)),
                      child: Text(l10n.retry),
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
                      children: [
                        const SizedBox(height: 120),
                        const Icon(
                          Icons.receipt_long_outlined,
                          size: 60,
                          color: AppColors.inputBorder,
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Text(
                            l10n.noOrdersInStatus,
                            style: const TextStyle(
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
                              child: Text(l10n.previous),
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
                              child: Text(l10n.next),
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

  String _localizedStatus(AppLocalizations l10n) {
    switch (order.status) {
      case 'preparing':
        return l10n.preparing;
      case 'shipped':
        return l10n.shipped;
      case 'received':
        return l10n.received;
      default:
        return order.statusLabel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final count = order.totalBooksCount;
    final booksText = count == 1 ? l10n.oneBook : '$count ${l10n.booksWord}';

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
                  '${l10n.orderLabel} #${order.id}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                OrderStatusBadge(
                  status: order.status,
                  label: _localizedStatus(l10n),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$booksText · ${order.totalPrice.toStringAsFixed(0)} ${l10n.currencySyp}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                PaymentStatusBadge(
                  isPaid: order.isPaid,
                  label: order.isPaid ? l10n.paid : l10n.unpaid,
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
                  Text(
                    l10n.viewDetails,
                    style: const TextStyle(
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