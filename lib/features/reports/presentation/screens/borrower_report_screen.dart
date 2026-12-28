import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../books/presentation/widgets/category_chip.dart';
import '../../data/models/report_model.dart';
import '../providers/report_provider.dart';

class BorrowerReportScreen extends ConsumerStatefulWidget {
  const BorrowerReportScreen({super.key});

  @override
  ConsumerState<BorrowerReportScreen> createState() =>
      _BorrowerReportScreenState();
}

class _BorrowerReportScreenState extends ConsumerState<BorrowerReportScreen> {
  late DateTime _fromDate;
  late DateTime _toDate;
  String _group = 'month'; // 'day' | 'month'
  int _selectedChartTab = 0; // 0 = الطلبيات، 1 = الكتب المستعارة

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _toDate = now;
    _fromDate = DateTime(now.year, now.month - 2, 1);
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pickDateRange() async {
    final l10n = AppLocalizations.of(context)!;

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024, 1, 1),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange: DateTimeRange(start: _fromDate, end: _toDate),
      helpText: l10n.selectReportPeriod,
    );

    if (picked != null) {
      setState(() {
        _fromDate = picked.start;
        _toDate = picked.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        title: Text(
          l10n.borrowingReport,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async => ref.invalidate(borrowerReportProvider(filter)),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            // بطاقة اختيار الفترة الزمنية ونوع التجميع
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
                  Text(
                    l10n.timePeriod,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _pickDateRange,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.date_range_outlined,
                            size: 18,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${l10n.from} ${filter.from}  ${l10n.to}  ${filter.to}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.change,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        l10n.groupBy,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      CategoryChip(
                        label: l10n.monthly,
                        isSelected: _group == 'month',
                        onTap: () => setState(() => _group = 'month'),
                      ),
                      CategoryChip(
                        label: l10n.daily,
                        isSelected: _group == 'day',
                        onTap: () => setState(() => _group = 'day'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // بيانات التقرير
            reportAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.only(top: 60),
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
              error: (_, __) => Padding(
                padding: const EdgeInsets.only(top: 48),
                child: Column(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: AppColors.badgeDangerText,
                      size: 36,
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.failedLoadReport),
                    TextButton(
                      onPressed: () =>
                          ref.invalidate(borrowerReportProvider(filter)),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
              data: (summary) {
                final activeReport = _selectedChartTab == 0
                    ? summary.ordersReport
                    : summary.borrowedBooksReport;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // بطاقتا الملخص (KPI Cards)
                    Row(
                      children: [
                        Expanded(
                          child: _KpiCard(
                            title: l10n.ordersCount,
                            value: '${summary.ordersReport.total}',
                            icon: Icons.receipt_long_outlined,
                            accentColor: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _KpiCard(
                            title: l10n.borrowedBooks,
                            value: '${summary.borrowedBooksReport.total}',
                            icon: Icons.menu_book_outlined,
                            accentColor: AppColors.badgeSuccessText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // تبديل عرض المخطط بين الطلبيات والكتب
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        CategoryChip(
                          label: l10n.ordersChart,
                          isSelected: _selectedChartTab == 0,
                          onTap: () => setState(() => _selectedChartTab = 0),
                        ),
                        CategoryChip(
                          label: l10n.borrowedBooksChart,
                          isSelected: _selectedChartTab == 1,
                          onTap: () => setState(() => _selectedChartTab = 1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // المخطط البياني
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: activeReport.series.isEmpty
                          ? SizedBox(
                              height: 150,
                              child: Center(
                                child: Text(
                                  l10n.noDataInPeriod,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            )
                          : _SimpleBarChart(
                              points: activeReport.series,
                              barColor: _selectedChartTab == 0
                                  ? AppColors.primary
                                  : AppColors.badgeSuccessText,
                            ),
                    ),
                    const SizedBox(height: 18),

                    // جدول التفاصيل الرقمية تحت المخطط
                    if (activeReport.series.isNotEmpty) ...[
                      Text(
                        l10n.detailsByPeriod,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: activeReport.series.length,
                          separatorBuilder: (_, __) => const Divider(
                            height: 1,
                            color: AppColors.border,
                          ),
                          itemBuilder: (_, index) {
                            final point = activeReport.series[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    point.label,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.chipBg,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      '${point.count}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color accentColor;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(icon, size: 18, color: accentColor),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// مخطط أعمدة خفيف ومطابق لهوية التطبيق بدون مكتبات خارجية
class _SimpleBarChart extends StatelessWidget {
  final List<ReportPoint> points;
  final Color barColor;

  const _SimpleBarChart({
    required this.points,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    final maxCount = points.fold<int>(1, (m, p) => math.max(m, p.count));
    const maxBarHeight = 130.0;

    return SizedBox(
      height: 185,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: points.map((point) {
            final ratio = point.count / maxCount;
            final barHeight = math.max(8.0, ratio * maxBarHeight);

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${point.count}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 28,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    point.label,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}