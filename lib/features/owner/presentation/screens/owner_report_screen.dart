import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../reports/data/models/report_model.dart';
import '../../../reports/presentation/providers/report_provider.dart';

class OwnerReportScreen extends ConsumerStatefulWidget {
  const OwnerReportScreen({super.key});

  @override
  ConsumerState<OwnerReportScreen> createState() => _OwnerReportScreenState();
}

class _OwnerReportScreenState extends ConsumerState<OwnerReportScreen> {
  late DateTime _fromDate;
  late DateTime _toDate;
  String _group = 'month'; // 'month' | 'day'

  @override
  void initState() {
    super.initState();
    _toDate = DateTime.now();
    _fromDate = _toDate.subtract(const Duration(days: 30));
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? _fromDate : _toDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked == null) return;
    setState(() {
      if (isFrom) {
        _fromDate = picked;
      } else {
        _toDate = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filter = ReportFilter(
      from: _formatDate(_fromDate),
      to: _formatDate(_toDate),
      group: _group,
    );
    final reportAsync = ref.watch(borrowerReportProvider(filter));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: const Text(
          'تقرير المالك',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // اختيار الفترة الزمنية
            Row(
              children: [
                Expanded(
                  child: _buildDateButton(
                    label: 'من',
                    value: _formatDate(_fromDate),
                    onTap: () => _pickDate(isFrom: true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDateButton(
                    label: 'إلى',
                    value: _formatDate(_toDate),
                    onTap: () => _pickDate(isFrom: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // اختيار التجميع: شهري / يومي
            Row(
              children: [
                ChoiceChip(
                  label: const Text('شهري'),
                  selected: _group == 'month',
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.chipBg,
                  labelStyle: TextStyle(
                    color: _group == 'month'
                        ? AppColors.card
                        : AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                  onSelected: (_) => setState(() => _group = 'month'),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('يومي'),
                  selected: _group == 'day',
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.chipBg,
                  labelStyle: TextStyle(
                    color: _group == 'day'
                        ? AppColors.card
                        : AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                  onSelected: (_) => setState(() => _group = 'day'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            reportAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
              error: (_, __) => Column(
                children: [
                  const Text(
                    'تعذّر تحميل التقرير حالياً',
                    style: TextStyle(color: AppColors.badgeDangerText),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(borrowerReportProvider(filter)),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
              data: (summary) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildTotalCard(
                          'إجمالي الطلبات',
                          summary.ordersReport.total.toString(),
                          AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildTotalCard(
                          'الكتب المستعارة',
                          summary.borrowedBooksReport.total.toString(),
                          AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSeriesCard('تفاصيل الطلبات', summary.ordersReport),
                  const SizedBox(height: 14),
                  _buildSeriesCard(
                    'تفاصيل الكتب المستعارة',
                    summary.borrowedBooksReport,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateButton({
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$label: $value',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
            const Icon(
              Icons.calendar_today_outlined,
              size: 16,
              color: AppColors.primaryDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalCard(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeriesCard(String title, ReportData report) {
    int maxCount = 0;
    for (final point in report.series) {
      if (point.count > maxCount) maxCount = point.count;
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (report.series.isEmpty)
            const Text(
              'لا توجد بيانات خلال هذه الفترة',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            )
          else
            ...report.series.map((point) {
              final double ratio = maxCount == 0 ? 0 : point.count / maxCount;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          point.label,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          point.count.toString(),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: ratio,
                        minHeight: 8,
                        backgroundColor: AppColors.chipBg,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
