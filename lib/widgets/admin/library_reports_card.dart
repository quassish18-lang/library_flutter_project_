import 'dart:ui';
import 'package:flutter/material.dart';
import '../../models/library_order_model.dart';

enum ReportType {
  borrowedBooks,
  ordersCount,
}

extension ReportTypeLabel on ReportType {
  String get title {
    switch (this) {
      case ReportType.borrowedBooks:
        return "تقرير الكتب المستعارة (Borrowed Books)";
      case ReportType.ordersCount:
        return "تقرير الطلبيات (Orders Report)";
    }
  }
}

class LibraryReportsCard extends StatefulWidget {
  final List<LibraryOrderModel> orders;

  const LibraryReportsCard({super.key, required this.orders});

  @override
  State<LibraryReportsCard> createState() => _LibraryReportsCardState();
}

class _LibraryReportsCardState extends State<LibraryReportsCard> {
  ReportType _selectedReportType = ReportType.borrowedBooks;
  late DateTime _fromDate;
  late DateTime _toDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _toDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    _fromDate = DateTime(now.year, now.month, now.day)
        .subtract(const Duration(days: 30));
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return "$d/$m/${date.year}";
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final initial = isFrom ? _fromDate : _toDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2023),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF7C5CFF),
              surface: Color(0xFF131931),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isFrom) {
          _fromDate = DateTime(picked.year, picked.month, picked.day);
          if (_fromDate.isAfter(_toDate)) {
            _toDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
          }
        } else {
          _toDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
          if (_toDate.isBefore(_fromDate)) {
            _fromDate = DateTime(picked.year, picked.month, picked.day);
          }
        }
      });
    }
  }

  void _applyQuickRange(int days) {
    final now = DateTime.now();
    setState(() {
      _toDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
      _fromDate = DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: days));
    });
  }

  List<LibraryOrderModel> get _filteredOrdersInRange {
    return widget.orders.where((order) {
      final d = order.orderDate;
      return !d.isBefore(_fromDate) && !d.isAfter(_toDate);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredOrdersInRange;
    final borrowedBooksCount = filtered
        .where(
          (o) =>
              o.orderStatus == OrderStatus.sent ||
              o.orderStatus == OrderStatus.received,
        )
        .length;
    final totalOrdersCount = filtered.length;

    return ClipRRect(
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
              const Row(
                children: [
                  Icon(
                    Icons.analytics_outlined,
                    color: Color(0xFF00D1FF),
                    size: 22,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Period Reports (تقارير الفترة الزمنية)",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                "Choose a report type and time range to view borrowed books and orders count",
                style: TextStyle(
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 18),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 760;
                  final reportDropdown = DropdownButtonFormField<ReportType>(
                    value: _selectedReportType,
                    dropdownColor: const Color(0xFF141A33),
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Color(0xFF00D1FF),
                    ),
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                    decoration: InputDecoration(
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFF00D1FF),
                          width: 1.5,
                        ),
                      ),
                    ),
                    items: ReportType.values
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(type.title),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedReportType = val);
                      }
                    },
                  );

                  final fromPicker = _DateRangeButton(
                    label: "From Date (من)",
                    value: _formatDate(_fromDate),
                    onTap: () => _pickDate(isFrom: true),
                  );

                  final toPicker = _DateRangeButton(
                    label: "To Date (إلى)",
                    value: _formatDate(_toDate),
                    onTap: () => _pickDate(isFrom: false),
                  );

                  if (isWide) {
                    return Row(
                      children: [
                        Expanded(flex: 2, child: reportDropdown),
                        const SizedBox(width: 14),
                        Expanded(child: fromPicker),
                        const SizedBox(width: 14),
                        Expanded(child: toPicker),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      reportDropdown,
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: fromPicker),
                          const SizedBox(width: 12),
                          Expanded(child: toPicker),
                        ],
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _QuickRangeChip(
                    label: "Last 7 Days",
                    onTap: () => _applyQuickRange(7),
                  ),
                  _QuickRangeChip(
                    label: "Last 30 Days",
                    onTap: () => _applyQuickRange(30),
                  ),
                  _QuickRangeChip(
                    label: "Last 90 Days",
                    onTap: () => _applyQuickRange(90),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF7C5CFF).withOpacity(0.20),
                      const Color(0xFF00D1FF).withOpacity(0.10),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF00D1FF).withOpacity(0.45),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selectedReportType.title,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Period: ${_formatDate(_fromDate)}  →  ${_formatDate(_toDate)}",
                            style: TextStyle(
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _selectedReportType == ReportType.borrowedBooks
                              ? "$borrowedBooksCount"
                              : "$totalOrdersCount",
                          style: const TextStyle(
                            color: Color(0xFF00D1FF),
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          _selectedReportType == ReportType.borrowedBooks
                              ? "Borrowed Books"
                              : "Total Orders",
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateRangeButton extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _DateRangeButton({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_rounded,
              color: Color(0xFF9E8BFF),
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickRangeChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickRangeChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      side: BorderSide(color: Colors.white.withOpacity(0.15)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}