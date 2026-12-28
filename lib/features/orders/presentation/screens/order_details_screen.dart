import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../books/presentation/widgets/book_card.dart';
import '../../data/models/order_model.dart';
import '../providers/orders_provider.dart';
import '../widgets/order_status_badge.dart';

class OrderDetailsScreen extends ConsumerStatefulWidget {
  final int orderId;

  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  ConsumerState<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends ConsumerState<OrderDetailsScreen> {
  bool _isUpdating = false;

  String _localizedStatus(AppLocalizations l10n, OrderModel order) {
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

  String _localizedPaymentMethod(AppLocalizations l10n, OrderModel order) {
    final raw = order.paymentMethodLabel.toLowerCase();
    if (raw.contains('نقد') || raw.contains('cash')) {
      return l10n.cashOnDelivery;
    }
    if (raw.contains('حوالة') ||
        raw.contains('إلكترون') ||
        raw.contains('transfer') ||
        raw.contains('bank') ||
        raw.contains('electronic')) {
      return l10n.bankTransfer;
    }
    return order.paymentMethodLabel;
  }

  Future<void> _confirmAndMarkReceived(OrderModel order) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.card,
        title: Text(
          l10n.confirmReceiptTitle,
          style: const TextStyle(color: AppColors.primaryDark),
        ),
        content: Text(
          l10n.confirmReceiptMessage(order.id),
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.card,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.yesMarkReceived),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isUpdating = true);
    try {
      await ref.read(markOrderReceivedProvider)(order.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.orderMarkedReceivedSuccess)),
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      String msg = l10n.failedUpdateOrderStatus;
      if (data is Map<String, dynamic> && data['message'] is String) {
        msg = data['message'] as String;
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.serverConnectionError)),
        );
      }
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final orderAsync = ref.watch(orderDetailsProvider(widget.orderId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        title: Text(
          '${l10n.orderDetails} #${widget.orderId}',
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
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
              Text(l10n.failedLoadOrderDetails),
              TextButton(
                onPressed: () =>
                    ref.invalidate(orderDetailsProvider(widget.orderId)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
        data: (order) {
          return Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async =>
                      ref.invalidate(orderDetailsProvider(widget.orderId)),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      // بطاقة ملخص الحالة والدفع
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
                                Text(
                                  '${l10n.orderLabel} #${order.id}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                                OrderStatusBadge(
                                  status: order.status,
                                  label: _localizedStatus(l10n, order),
                                ),
                              ],
                            ),
                            const Divider(height: 20, color: AppColors.border),
                            _InfoRow(
                              label: l10n.paymentStatus,
                              trailing: PaymentStatusBadge(
                                isPaid: order.isPaid,
                                label: order.isPaid ? l10n.paid : l10n.unpaid,
                              ),
                            ),
                            const SizedBox(height: 8),
                            _InfoRow(
                              label: l10n.paymentMethod,
                              value: _localizedPaymentMethod(l10n, order),
                            ),
                            if (order.paymentInfo != null &&
                                order.paymentInfo!.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              _InfoRow(
                                label: l10n.paymentInfo,
                                value: order.paymentInfo!,
                              ),
                            ],
                            const SizedBox(height: 8),
                            _InfoRow(
                              label: l10n.address,
                              value: order.address.isNotEmpty
                                  ? order.address
                                  : l10n.notSpecified,
                            ),
                            if (order.formattedCreatedAt.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              _InfoRow(
                                label: l10n.orderDate,
                                value: order.formattedCreatedAt,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // قائمة الكتب وتواريخ الإرجاع
                      Text(
                        '${l10n.borrowedBooks} (${order.items.length})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...order.items.map((item) => _OrderItemCard(item: item)),
                    ],
                  ),
                ),
              ),

              // الشريط السفلي (الإجمالي + زر "تم الاستلام" عند حالة shipped فقط)
              Container(
                padding: EdgeInsets.fromLTRB(
                  20,
                  14,
                  20,
                  MediaQuery.of(context).padding.bottom + 14,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.totalPrice,
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${order.totalPrice.toStringAsFixed(0)} ${l10n.currencySyp}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    if (order.canMarkAsReceived) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.card,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: _isUpdating
                              ? null
                              : () => _confirmAndMarkReceived(order),
                          icon: _isUpdating
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.card,
                                  ),
                                )
                              : const Icon(Icons.check_circle_outline),
                          label: Text(
                            l10n.markAsReceived,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? trailing;

  const _InfoRow({required this.label, this.value, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: 12),
        if (trailing != null)
          trailing!
        else
          Flexible(
            child: Text(
              value ?? '',
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
      ],
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  final OrderItemModel item;

  const _OrderItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final daysLeft = item.daysLeft;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BookCover(
            coverUrl: item.bookCoverUrl,
            title: item.bookTitle,
            width: 48,
            height: 70,
            fontSize: 10,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.bookTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${l10n.quantity}: ${item.quantity} · ${item.subtotal.toStringAsFixed(0)} ${l10n.currencySyp}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.event_outlined,
                          size: 14,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${l10n.returnDateLabel}: ${item.returnDate}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    if (daysLeft != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: daysLeft <= 3
                              ? AppColors.badgeDangerBg
                              : AppColors.badgePreparingBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          daysLeft < 0
                              ? l10n.overdueDays(daysLeft.abs())
                              : l10n.remainingDays(daysLeft),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: daysLeft <= 3
                                ? AppColors.badgeDangerText
                                : AppColors.badgePreparingText,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}