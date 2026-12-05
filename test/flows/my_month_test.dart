import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/features/reports/src/reports_data.dart';

import 'helpers.dart';

/// FR-MF-205: my month (collected, visits, promises kept, attendance) reads the MF `GET /reports/me` shape,
/// keeps the last answer for offline reading, and never shows a target or a rank.
void main() {
  test('monthOf shifts across a year boundary', () {
    expect(monthOf('2026-01-15', delta: -1), '2025-12');
    expect(monthOf('2026-11-17'), '2026-11');
  });

  test('MyMonth reads the totals of the MF answer', () {
    final m = MyMonth.fromJson({
      'month': '2026-11',
      'rows': const [],
      'totals': {'receipts': 18, 'collectedPoisha': 4850000, 'visits': 31, 'promises': 6, 'promisesKept': 4, 'presentDays': 21, 'lateDays': 2},
    });
    expect(m.receipts, 18);
    expect(m.collectedPoisha, 4850000);
    expect(m.promisesKept, 4);
    expect(m.lateDays, 2);
    expect(m.fetchedAt, isNull);
  });

  test('the service asks the server, then falls back to the phone copy when the network is gone', () async {
    final h = Harness();
    await h.signIn();
    final svc = h.container.read(reportsServiceProvider);
    final (online, err) = await svc.myMonth('2026-11');
    expect(err, isNull);
    expect(online!.collectedPoisha, 4850000);
    h.api.offline = true;
    final (cached, err2) = await svc.myMonth('2026-11');
    expect(err2, ReportError.offline);
    expect(cached!.collectedPoisha, 4850000);
    expect(cached.fetchedAt, isNotNull);
    final (none, err3) = await svc.myMonth('2026-10');
    expect(none, isNull);
    expect(err3, ReportError.offline);
  });
}
