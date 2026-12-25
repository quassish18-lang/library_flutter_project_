import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../../data/models/report_model.dart';
import '../../data/report_repository.dart';

class ReportFilter {
  final String from;
  final String to;
  final String group; // 'day' | 'month'

  const ReportFilter({
    required this.from,
    required this.to,
    this.group = 'month',
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReportFilter &&
          other.from == from &&
          other.to == to &&
          other.group == group;

  @override
  int get hashCode => Object.hash(from, to, group);
}

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ReportRepository(dio);
});

final borrowerReportProvider =
    FutureProvider.autoDispose.family<BorrowerReportSummary, ReportFilter>(
  (ref, filter) async {
    return ref.read(reportRepositoryProvider).getBorrowerSummary(
          from: filter.from,
          to: filter.to,
          group: filter.group,
        );
  },
);