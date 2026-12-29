import 'dart:ui';
import 'package:flutter/material.dart';
import '../../models/library_order_model.dart';
import 'package:get/get.dart';
class OrdersManagementCard extends StatelessWidget {
  final List<LibraryOrderModel> orders;
  final void Function(String orderId, OrderStatus status) onOrderStatusChanged;
  final void Function(String orderId, PaymentStatus status)
  onPaymentStatusChanged;
  final VoidCallback? onSave;

  const OrdersManagementCard({
    super.key,
    required this.orders,
    required this.onOrderStatusChanged,
    required this.onPaymentStatusChanged,
    this.onSave,
  });

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return "$d/$m/${date.year}";
  }

  Color _orderStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.preparing:
        return const Color(0xFFFFB84D);
      case OrderStatus.sent:
        return const Color(0xFF00D1FF);
      case OrderStatus.received:
        return const Color(0xFF4ADE80);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.assignment_turned_in_rounded,
                            color: Color(0xFF00D1FF),
                            size: 22,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Borrow Orders & Payment Status",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7C5CFF).withOpacity(0.22),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF9E8BFF).withOpacity(0.5),
                          ),
                        ),
                        child: Text(
                          "${orders.length} orders",
                          style: const TextStyle(
                            color: Color(0xFF9E8BFF),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Update order fulfillment (قيد التحضير – تم الإرسال – مستلمة) and payment state (غير مدفوع – مدفوع)",
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 18),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      dataRowColor: WidgetStateProperty.all(Colors.transparent),
                      dividerThickness: 0.6,
                      columns: const [
                        DataColumn(
                          label: Text(
                            "Order ID",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Student",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Book",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Location",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Return Date",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Order Status",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            "Payment Status",
                            style: TextStyle(
                              color: Color(0xFF00D1FF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                      rows: orders.map((order) {
                        final statusColor = _orderStatusColor(
                          order.orderStatus,
                        );
                        final isPaid =
                            order.paymentStatus == PaymentStatus.paid;

                        return DataRow(
                          cells: [
                            DataCell(
                              Text(
                                order.id,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                order.studentName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(Text(order.bookTitle)),
                            DataCell(
                              Text(
                                order.location,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            DataCell(
                              Text(
                                _formatDate(order.returnDate),
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),
                            DataCell(
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: statusColor.withOpacity(0.55),
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<OrderStatus>(
                                    value: order.orderStatus,
                                    dropdownColor: const Color(0xFF141A33),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: statusColor,
                                      size: 18,
                                    ),
                                    items: OrderStatus.values
                                        .map(
                                          (st) => DropdownMenuItem(
                                            value: st,
                                            child: Text(
                                              st.label,
                                              style: TextStyle(
                                                color: _orderStatusColor(st),
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (newStatus) {
                                      if (newStatus != null) {
                                        onOrderStatusChanged(
                                          order.id,
                                          newStatus,
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isPaid
                                      ? const Color(
                                          0xFF00D1FF,
                                        ).withOpacity(0.15)
                                      : const Color(
                                          0xFFFF6B8B,
                                        ).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isPaid
                                        ? const Color(
                                            0xFF00D1FF,
                                          ).withOpacity(0.6)
                                        : const Color(
                                            0xFFFF6B8B,
                                          ).withOpacity(0.6),
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<PaymentStatus>(
                                    value: order.paymentStatus,
                                    dropdownColor: const Color(0xFF141A33),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: isPaid
                                          ? const Color(0xFF00D1FF)
                                          : const Color(0xFFFF6B8B),
                                      size: 18,
                                    ),
                                    items: PaymentStatus.values
                                        .map(
                                          (ps) => DropdownMenuItem(
                                            value: ps,
                                            child: Text(
                                              ps.label,
                                              style: TextStyle(
                                                color: ps == PaymentStatus.paid
                                                    ? const Color(0xFF00D1FF)
                                                    : const Color(0xFFFF6B8B),
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (newPayment) {
                                      if (newPayment != null) {
                                        onPaymentStatusChanged(
                                          order.id,
                                          newPayment,
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SizedBox(
              height: 50,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C5CFF), Color(0xFF00D1FF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7C5CFF).withOpacity(0.38),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: onSave ?? () {},
                  icon: const Icon(Icons.save_rounded, size: 20),
                  label: Text(
                    "Save".tr,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  style: ElevatedButton.styleFrom(
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
