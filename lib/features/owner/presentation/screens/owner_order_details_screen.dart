import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../orders/data/models/order_model.dart';
import '../../../orders/presentation/providers/orders_provider.dart';
import '../providers/owner_provider.dart';

class OwnerOrderDetailsScreen extends ConsumerWidget {
  final int orderId;

  const OwnerOrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderAsync = ref.watch(orderDetailsProvider(orderId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: Text(
          'تفاصيل الطلب #$orderId',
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
              const Text(
                'تعذّر تحميل تفاصيل الطلب',
                style: TextStyle(color: AppColors.badgeDangerText),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => ref.invalidate(orderDetailsProvider(orderId)),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
        data: (order) => _buildContent(context, ref, order),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, OrderModel order) {
    Color statusBg = AppColors.badgePreparingBg;
    Color statusFg = AppColors.badgePreparingText;
    if (order.status == 'shipped') {
      statusBg = AppColors.badgeShippedBg;
      statusFg = AppColors.badgeShippedText;
    } else if (order.status == 'received') {
      statusBg = AppColors.badgeSuccessBg;
      statusFg = AppColors.badgeSuccessText;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    _buildBadge(order.statusLabel, statusBg, statusFg),
                    _buildBadge(
                      order.paymentStatusLabel,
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
                _buildInfoRow('التاريخ', order.formattedCreatedAt),
                _buildInfoRow('العنوان', order.address),
                _buildInfoRow('طريقة الدفع', order.paymentMethodLabel),
                if (order.paymentInfo != null && order.paymentInfo!.isNotEmpty)
                  _buildInfoRow('معلومات الدفع', order.paymentInfo!),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // قائمة الكتب داخل الطلب
          const Text(
            'الكتب المطلوبة',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildItemCard(item),
            ),
          ),
          const SizedBox(height: 8),

          // المجموع الكلي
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
                const Text(
                  'الإجمالي',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${order.totalPrice.toStringAsFixed(0)} ل.س',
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

          // زر تغيير الحالة (للمالك فقط: preparing -> shipped)
          if (order.status == 'preparing')
            ElevatedButton(
              onPressed: () async {
                try {
                  await ref.read(ownerRepositoryProvider).shipOrder(order.id);
                  ref.invalidate(orderDetailsProvider(order.id));
                  ref.invalidate(ordersProvider);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم تحديث الحالة إلى: تم الإرسال'),
                    ),
                  );
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تعذّر تحديث حالة الطلب')),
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
              child: const Text(
                'تغيير الحالة إلى: تم الإرسال',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          const SizedBox(height: 10),

          // زر تبديل حالة الدفع (مدفوع <-> غير مدفوع)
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
                          ? 'تم تحديث الدفع إلى: مدفوع'
                          : 'تم تحديث الدفع إلى: غير مدفوع',
                    ),
                  ),
                );
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تعذّر تحديث حالة الدفع')),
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
              order.isPaid
                  ? 'تغيير الدفع إلى: غير مدفوع'
                  : 'تغيير الدفع إلى: مدفوع',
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

  Widget _buildItemCard(OrderItemModel item) {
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
                'الكمية: ${item.quantity} · السعر: ${item.price.toStringAsFixed(0)} ل.س',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '${item.subtotal.toStringAsFixed(0)} ل.س',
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
              'موعد الإرجاع: ${item.returnDate}',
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
