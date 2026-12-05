import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/attendance/src/attendance_data.dart';

import 'helpers.dart';

/// The Ashar Alo server names a day `date` and carries its events; the phone stores it without crashing the sync.
void main() {
  test('an MF attendance day (date, events, override) is stored with first in and last out worked out', () async {
    final h = Harness();
    await h.signIn();
    final db = h.read(databaseProvider);
    await AttendanceDayPullHandler().upsert(db, 'u1:2026-11-16', {
      'userId': 'u1',
      'date': '2026-11-16',
      'status': 'late',
      'late': true,
      'lateMin': 25,
      'breakMin': 30,
      'overBreakMin': 0,
      'events': [
        {'type': 'work_in', 'at': '2026-11-16T03:25:00.000Z'},
        {'type': 'break_start', 'at': '2026-11-16T06:00:00.000Z'},
        {'type': 'break_end', 'at': '2026-11-16T06:30:00.000Z'},
        {'type': 'work_out', 'at': '2026-11-16T11:00:00.000Z'},
      ],
      'override': {'status': 'present', 'reason': 'বাজারে ছিলেন', 'by': 'u9', 'at': '2026-11-17T04:00:00.000Z'},
    });
    final row = await (db.select(db.attendanceDays)..where((t) => t.businessDate.equals('2026-11-16'))).getSingle();
    expect(row.status, 'late');
    expect(row.lateMin, 25);
    expect(row.firstIn!.toUtc(), DateTime.utc(2026, 11, 16, 3, 25));
    expect(row.lastOut!.toUtc(), DateTime.utc(2026, 11, 16, 11));
    expect(row.overrideJson, contains('বাজারে ছিলেন'));
    await h.dispose();
  });

  test('the older shape (businessDate, firstIn, lastOut) still works', () async {
    final h = Harness();
    await h.signIn();
    final db = h.read(databaseProvider);
    await AttendanceDayPullHandler().upsert(db, 'x', {'businessDate': '2026-11-15', 'status': 'present', 'firstIn': '2026-11-15T03:00:00.000Z', 'lastOut': '2026-11-15T11:00:00.000Z'});
    final row = await (db.select(db.attendanceDays)..where((t) => t.businessDate.equals('2026-11-15'))).getSingle();
    expect(row.firstIn!.toUtc(), DateTime.utc(2026, 11, 15, 3));
    await h.dispose();
  });
}
