import 'package:flutter/material.dart';
import '../models/borrow_request_model.dart';

class BorrowPaymentSelector extends StatelessWidget {
  final PaymentMethodType selectedMethod;
  final ValueChanged<PaymentMethodType> onMethodChanged;
  final TextEditingController detailsController;

  const BorrowPaymentSelector({
    super.key,
    required this.selectedMethod,
    required this.onMethodChanged,
    required this.detailsController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Payment Method",
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _PaymentOptionTile(
                label: "Cash",
                icon: Icons.payments_outlined,
                isSelected: selectedMethod == PaymentMethodType.cash,
                onTap: () => onMethodChanged(PaymentMethodType.cash),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _PaymentOptionTile(
                label: "Card",
                icon: Icons.credit_card_rounded,
                isSelected: selectedMethod == PaymentMethodType.card,
                onTap: () => onMethodChanged(PaymentMethodType.card),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (selectedMethod == PaymentMethodType.card)
          TextField(
            controller: detailsController,
            keyboardType: TextInputType.number,
            decoration: _inputDecoration(
              hint: "Enter card last 4 digits or reference...",
              icon: Icons.credit_card_rounded,
            ),
          )
        else
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: Color(0xFF00D1FF),
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Payment will be settled in cash upon book pickup/delivery.",
                    style: TextStyle(
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 13.5,
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF9E8BFF)),
      filled: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF7C5CFF), width: 1.5),
      ),
    );
  }
}

class _PaymentOptionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOptionTile({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    const Color(0xFF7C5CFF).withOpacity(0.32),
                    const Color(0xFF00D1FF).withOpacity(0.16),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF00D1FF)
                : const Color.fromARGB(255, 130, 117, 117).withOpacity(0.16),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF00D1FF) : const Color.fromARGB(255, 163, 143, 143),
              size: 22,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color.fromARGB(255, 133, 112, 112),
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}