import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../orders/data/models/order_model.dart';
import '../../../orders/presentation/providers/orders_provider.dart';
import '../providers/owner_provider.dart';

class OwnerOrderDetailsScreen extends ConsumerWidget {
  final int orderId;

  const OwnerOrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final orderAsync = ref.watch(orderDetailsProvider(orderId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: Text(
          '${l10n.orderDetails} #$orderId',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: orderAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (_, __) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.failedLoadOrderDetails,
                style: const TextStyle(color: AppColors.badgeDangerText),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => ref.invalidate(orderDetailsProvider(orderId)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
        data: (order) => _buildContent(context, ref, order, l10n),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    OrderModel order,
    AppLocalizations l10n,
  ) {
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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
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
                    _buildBadge(statusText, statusBg, statusFg),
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
                const SizedBox(height: 12),
                _buildInfoRow(l10n.orderDate, order.formattedCreatedAt),
                _buildInfoRow(l10n.address, order.address),
                _buildInfoRow(l10n.paymentMethod, order.paymentMethodLabel),
                if (order.paymentInfo != null && order.paymentInfo!.isNotEmpty)
                  _buildInfoRow(l10n.paymentInfo, order.paymentInfo!),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.ownerRequestedBooks,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildItemCard(item, l10n),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.total,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${order.totalPrice.toStringAsFixed(0)} ${l10n.currencySyp}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (order.status == 'preparing')
            ElevatedButton(
              onPressed: () async {
                try {
                  await ref.read(ownerRepositoryProvider).shipOrder(order.id);
                  ref.invalidate(orderDetailsProvider(order.id));
                  ref.invalidate(ordersProvider);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.ownerShippedSuccess)),
                  );
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.failedUpdateOrderStatus)),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.card,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                l10n.ownerMarkShippedBtn,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () async {
              final nextStatus = order.isPaid ? 'unpaid' : 'paid';
              try {
                await ref
                    .read(ownerRepositoryProvider)
                    .updatePaymentStatus(
                      orderId: order.id,
                      paymentStatus: nextStatus,
                    );
                ref.invalidate(orderDetailsProvider(order.id));
                ref.invalidate(ordersProvider);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      nextStatus == 'paid'
                          ? l10n.ownerPaidSuccess
                          : l10n.ownerUnpaidSuccess,
                    ),
                  ),
                );
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.ownerPaymentUpdateFailed)),
                );
              }
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryDark,
              side: const BorderSide(color: AppColors.primaryDark),
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              order.isPaid ? l10n.ownerMarkUnpaidBtn : l10n.ownerMarkPaidBtn,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(OrderItemModel item, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.bookTitle,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${l10n.quantity}: ${item.quantity} · ${l10n.price}: ${item.price.toStringAsFixed(0)} ${l10n.currencySyp}',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '${item.subtotal.toStringAsFixed(0)} ${l10n.currencySyp}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          if (item.returnDate.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '${l10n.returnDateLabel}: ${item.returnDate}',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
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
