import 'package:dio/dio.dart';

import 'models/report_model.dart';

class ReportRepository {
  final Dio _dio;

  ReportRepository(this._dio);

  Future<ReportData> getOrdersReport({
    required String from,
    required String to,
    String group = 'month',
  }) async {
    final response = await _dio.get(
      '/reports/orders',
      queryParameters: {
        'from': from,
        'to': to,
        'group': group,
      },
    );
    return _parseReport(response.data);
  }

  Future<ReportData> getBorrowedBooksReport({
    required String from,
    required String to,
  }) async {
    final response = await _dio.get(
      '/reports/borrowed-books',
      queryParameters: {
        'from': from,
        'to': to,
      },
    );
    return _parseReport(response.data);
  }

  Future<BorrowerReportSummary> getBorrowerSummary({
    required String from,
    required String to,
    String group = 'month',
  }) async {
    final results = await Future.wait([
      getOrdersReport(from: from, to: to, group: group),
      getBorrowedBooksReport(from: from, to: to),
    ]);

    return BorrowerReportSummary(
      ordersReport: results[0],
      borrowedBooksReport: results[1],
    );
  }

  ReportData _parseReport(dynamic body) {
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic>) {
        return ReportData.fromJson(data);
      }
      return ReportData.fromJson(body);
    }
    return const ReportData(total: 0, series: []);
  }
}