import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_models.dart';
import '../../../core/api/field_api.dart';
import '../../../core/providers.dart';

int _i(Object? v) => ((v as num?) ?? 0).toInt();

/// My month (FR-MF-205, field-api `GET /reports/me`): receipts and money collected, visits, promises made and
/// kept, days present and late. Money is poisha; an estimate of nothing: these are the server's counted figures.
class MyMonth {
  const MyMonth({
    required this.month,
    this.receipts = 0,
    this.collectedPoisha = 0,
    this.visits = 0,
    this.promises = 0,
    this.promisesKept = 0,
    this.presentDays = 0,
    this.lateDays = 0,
    this.fetchedAt,
  });

  factory MyMonth.fromJson(Json j, {DateTime? fetchedAt}) {
    final t = (j['totals'] as Json?) ?? const {};
    return MyMonth(
      month: (j['month'] as String?) ?? '',
      receipts: _i(t['receipts']),
      collectedPoisha: _i(t['collectedPoisha']),
      visits: _i(t['visits']),
      promises: _i(t['promises']),
      promisesKept: _i(t['promisesKept']),
      presentDays: _i(t['presentDays']),
      lateDays: _i(t['lateDays']),
      fetchedAt: fetchedAt,
    );
  }

  final String month;
  final int receipts;
  final int collectedPoisha;
  final int visits;
  final int promises;
  final int promisesKept;
  final int presentDays;
  final int lateDays;

  /// Set when the figures come from the phone's copy because the network failed.
  final DateTime? fetchedAt;
}

enum ReportError { offline, hidden, failed }

ReportError _err(ApiException e) => e.isNetwork ? ReportError.offline : (e.statusCode == 403 ? ReportError.hidden : ReportError.failed);

/// Reports are read online (ADR-MF-011: server-computed figures); my month is kept on the phone so the last
/// answer can still be read offline.
class ReportsService {
  ReportsService(this._ref);
  final Ref _ref;

  static String _key(String month) => 'mymonth_$month';

  Future<(MyMonth?, ReportError?)> myMonth(String month) async {
    final db = _ref.read(databaseProvider);
    try {
      final j = await _ref.read(fieldApiProvider).myMonth(month);
      final at = _ref.read(clockProvider).nowUtc();
      await db.kvSet(_key(month), jsonEncode({'at': at.toIso8601String(), 'body': j}));
      return (MyMonth.fromJson(j), null);
    } on ApiException catch (e) {
      final cached = await db.kvGet(_key(month));
      if (cached != null) {
        final c = jsonDecode(cached) as Json;
        return (MyMonth.fromJson(c['body'] as Json, fetchedAt: DateTime.parse(c['at'] as String)), _err(e));
      }
      return (null, _err(e));
    }
  }
}

final reportsServiceProvider = Provider<ReportsService>(ReportsService.new);

/// "2026-11" for a business date "2026-11-17", shifted by [delta] months.
String monthOf(String ymd, {int delta = 0}) {
  final p = ymd.split('-').map(int.parse).toList();
  final total = p[0] * 12 + (p[1] - 1) + delta;
  final y = total ~/ 12, m = total % 12 + 1;
  return '$y-${m.toString().padLeft(2, '0')}';
}
