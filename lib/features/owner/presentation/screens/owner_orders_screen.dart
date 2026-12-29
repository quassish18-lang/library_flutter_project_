import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../orders/data/models/order_model.dart';
import '../../../orders/presentation/providers/orders_provider.dart';
import 'owner_order_details_screen.dart';

class OwnerOrdersScreen extends ConsumerStatefulWidget {
  const OwnerOrdersScreen({super.key});

  @override
  ConsumerState<OwnerOrdersScreen> createState() => _OwnerOrdersScreenState();
}

class _OwnerOrdersScreenState extends ConsumerState<OwnerOrdersScreen> {
  String? _selectedStatus; // null = All

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final filters = [
      {'label': l10n.all, 'value': null},
      {'label': l10n.preparing, 'value': 'preparing'},
      {'label': l10n.shipped, 'value': 'shipped'},
      {'label': l10n.received, 'value': 'received'},
    ];

    final ordersAsync = ref.watch(
      ordersProvider(OrdersFilter(status: _selectedStatus)),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: Text(
          l10n.ownerOrdersTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = filters[index];
                final isSelected = _selectedStatus == filter['value'];

                return ChoiceChip(
                  label: Text(filter['label']!),
                  selected: isSelected,
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.chipBg,
                  labelStyle: TextStyle(
                    color: isSelected ? AppColors.card : AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                  onSelected: (_) {
                    setState(() => _selectedStatus = filter['value']);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ordersAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, __) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.failedLoadOrders,
                      style: const TextStyle(color: AppColors.badgeDangerText),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => ref.invalidate(ordersProvider),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
              data: (paginated) {
                final orders = paginated.items;
                if (orders.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.noOrdersInStatus,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                  itemCount: orders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return _buildOrderCard(orders[index], l10n);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(OrderModel order, AppLocalizations l10n) {
    Color statusBg = AppColors.badgePreparingBg;
    Color statusFg = AppColors.badgePreparingText;
    String statusText = l10n.preparing;
    if (order.status == 'shipped') {
      statusBg = AppColors.badgeShippedBg;
      statusFg = AppColors.badgeShippedText;
      statusText = l10n.shipped;
    } else if (order.status == 'received') {
      statusBg = AppColors.badgeSuccessBg;
      statusFg = AppColors.badgeSuccessText;
      statusText = l10n.received;
    }

    final int count = order.totalBooksCount;
    final String booksLabel = count == 1
        ? l10n.oneBook
        : '$count ${l10n.booksWord}';

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OwnerOrderDetailsScreen(orderId: order.id),
          ),
        );
      },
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
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                _buildBadge(statusText, statusBg, statusFg),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$booksLabel · ${order.totalPrice.toStringAsFixed(0)} ${l10n.currencySyp}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                _buildBadge(
                  order.isPaid ? l10n.paid : l10n.unpaid,
                  order.isPaid
                      ? AppColors.badgeSuccessBg
                      : AppColors.badgeDangerBg,
                  order.isPaid
                      ? AppColors.badgeSuccessText
                      : AppColors.badgeDangerText,
                ),
              ],
            ),
            if (order.formattedCreatedAt.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                order.formattedCreatedAt,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
