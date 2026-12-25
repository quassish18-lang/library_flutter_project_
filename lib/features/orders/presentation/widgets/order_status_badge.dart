import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;
  final String label;

  const OrderStatusBadge({
    super.key,
    required this.status,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;

    switch (status) {
      case 'shipped':
        bg = AppColors.badgeShippedBg;
        text = AppColors.badgeShippedText;
        break;
      case 'received':
        bg = AppColors.badgeSuccessBg;
        text = AppColors.badgeSuccessText;
        break;
      case 'preparing':
      default:
        bg = AppColors.badgePreparingBg;
        text = AppColors.badgePreparingText;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: text,
        ),
      ),
    );
  }
}

class PaymentStatusBadge extends StatelessWidget {
  final bool isPaid;
  final String label;

  const PaymentStatusBadge({
    super.key,
    required this.isPaid,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isPaid ? AppColors.badgeSuccessBg : AppColors.badgeDangerBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color:
              isPaid ? AppColors.badgeSuccessText : AppColors.badgeDangerText,
        ),
      ),
    );
  }
}