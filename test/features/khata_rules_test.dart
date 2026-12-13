import 'package:ashar_alo/features/khata/src/domain/khata_rules.dart';
import 'package:flutter_test/flutter_test.dart';

/// FR-MF-322…324: the Ledger books only arrange and add what the phone has.
void main() {
  SheetMember m(String id, {String? samity, int inst = 50000, bool due = false, int overdue = 0, int collected = 0, String? name}) => SheetMember(
        id: id,
        name: name ?? id,
        samityId: samity,
        samityLabel: samity == null ? null : '$samity · নাম',
        installmentPoisha: inst,
        dueToday: due,
        overduePoisha: overdue,
        outstandingPoisha: 1000000,
        collectedTodayPoisha: collected,
      );

  group('collection sheet', () {
    test('one sheet per samity, by label; members without a samity last', () {
      final sheets = buildSheets([m('a', samity: 'S-02'), m('b'), m('c', samity: 'S-01'), m('d', samity: 'S-02')]);
      expect([for (final s in sheets) s.samityId], ['S-01', 'S-02', null]);
      expect(sheets[1].memberCount, 2);
      expect(sheets.last.label, isNull);
    });

    test('inside a sheet: due today, then in arrears, then the rest; by name', () {
      final s = buildSheets([m('z', samity: 'S'), m('y', samity: 'S', overdue: 100), m('x', samity: 'S', due: true), m('w', samity: 'S', due: true)]).single;
      expect([for (final x in s.members) x.id], ['w', 'x', 'y', 'z']);
    });

    test('expected today counts only instalments that fall due today; collected counts everyone', () {
      final s = buildSheets([
        m('a', samity: 'S', due: true, inst: 50000, collected: 50000),
        m('b', samity: 'S', due: true, inst: 70000),
        m('c', samity: 'S', inst: 90000, collected: 20000), // not due today, paid something
      ]).single;
      expect(s.expectedTodayPoisha, 120000);
      expect(s.collectedTodayPoisha, 70000);
      expect(s.dueCount, 2);
      expect(s.paidCount, 2);
      expect(s.ratio, closeTo(70000 / 120000, 1e-9));
    });

    test('nothing expected: ratio is 0, never a division by zero; more than expected stops at 1', () {
      expect(buildSheets([m('a', samity: 'S', collected: 500)]).single.ratio, 0);
      expect(buildSheets([m('a', samity: 'S', due: true, inst: 100, collected: 500)]).single.ratio, 1);
    });

    test('a member with no plan expects nothing', () {
      expect(m('a', due: true, inst: 0).expectedTodayPoisha, 0);
    });
  });

  group('arrears buckets', () {
    test('by days, matured unpaid first', () {
      ArrearsBucket? b(int d, [bool matured = false]) => arrearsBucketOf(daysOverdue: d, maturedUnpaid: matured);
      expect(b(0), isNull);
      expect(b(-3), isNull);
      expect(b(1), ArrearsBucket.d1to7);
      expect(b(7), ArrearsBucket.d1to7);
      expect(b(8), ArrearsBucket.d8to30);
      expect(b(30), ArrearsBucket.d8to30);
      expect(b(31), ArrearsBucket.d31to90);
      expect(b(90), ArrearsBucket.d31to90);
      expect(b(91), ArrearsBucket.over90);
      expect(b(5, true), ArrearsBucket.matured);
      expect(b(0, true), ArrearsBucket.matured);
    });
  });

  group('instalment planner (no interest)', () {
    test('whole-taka instalments, the remainder on the last; the sum is exactly the total', () {
      final p = planInstalments(totalPoisha: 1000000, count: 3, frequency: PlanFrequency.weekly, firstDate: '2026-11-15');
      expect([for (final x in p) x.amountPoisha], [333300, 333300, 333400]);
      expect(p.fold<int>(0, (s, x) => s + x.amountPoisha), 1000000);
      expect([for (final x in p) x.no], [1, 2, 3]);
    });

    test('weekly and fortnightly dates', () {
      expect([for (final x in planInstalments(totalPoisha: 300000, count: 3, frequency: PlanFrequency.weekly, firstDate: '2026-12-25')) x.date], ['2026-12-25', '2027-01-01', '2027-01-08']);
      expect([for (final x in planInstalments(totalPoisha: 300000, count: 3, frequency: PlanFrequency.fortnightly, firstDate: '2026-02-20')) x.date], ['2026-02-20', '2026-03-06', '2026-03-20']);
    });

    test('monthly keeps the day of the month, or the last day of a shorter month, across the year end and a leap year', () {
      expect([for (final x in planInstalments(totalPoisha: 500000, count: 5, frequency: PlanFrequency.monthly, firstDate: '2027-10-31')) x.date],
          ['2027-10-31', '2027-11-30', '2027-12-31', '2028-01-31', '2028-02-29']);
    });

    test('not a plan: empty', () {
      const f = PlanFrequency.weekly;
      expect(planInstalments(totalPoisha: 0, count: 3, frequency: f, firstDate: '2026-11-15'), isEmpty);
      expect(planInstalments(totalPoisha: 100000, count: 0, frequency: f, firstDate: '2026-11-15'), isEmpty);
      expect(planInstalments(totalPoisha: 100, count: 3, frequency: f, firstDate: '2026-11-15'), isEmpty, reason: 'less than a taka each');
      expect(planInstalments(totalPoisha: 100000000, count: 521, frequency: f, firstDate: '2026-11-15'), isEmpty);
    });

    test('one instalment is the whole amount, poisha included', () {
      expect(planInstalments(totalPoisha: 123456, count: 1, frequency: PlanFrequency.monthly, firstDate: '2026-11-15').single.amountPoisha, 123456);
    });
  });
}
