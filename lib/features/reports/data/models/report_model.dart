class ReportPoint {
  final String label;
  final int count;

  const ReportPoint({
    required this.label,
    required this.count,
  });

  factory ReportPoint.fromJson(Map<String, dynamic> json) {
    return ReportPoint(
      label: json['label']?.toString() ?? '',
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }
}

class ReportData {
  final int total;
  final List<ReportPoint> series;

  const ReportData({
    required this.total,
    required this.series,
  });

  factory ReportData.fromJson(Map<String, dynamic> json) {
    final rawSeries = json['series'];
    final points = <ReportPoint>[];
    if (rawSeries is List) {
      for (final item in rawSeries) {
        if (item is Map<String, dynamic>) {
          points.add(ReportPoint.fromJson(item));
        }
      }
    }

    return ReportData(
      total: (json['total'] as num?)?.toInt() ?? 0,
      series: points,
    );
  }
}

class BorrowerReportSummary {
  final ReportData ordersReport;
  final ReportData borrowedBooksReport;

  const BorrowerReportSummary({
    required this.ordersReport,
    required this.borrowedBooksReport,
  });
}