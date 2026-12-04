import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/features/customers/src/data/customer_repository.dart';
import 'package:ashar_alo/features/customers/src/data/mf_pull.dart';
import 'package:ashar_alo/core/sync/sync_handlers.dart';

Map<String, dynamic> _customer({String payState = 'missedOne'}) => {
      'id': 'c-1',
      'code': 'AA-0001',
      'memberNo': 'M-17',
      'fatherName': 'রহিম',
      'nidLast4': '4321',
      'name': {'bn': 'করিম উদ্দিন', 'en': 'Karim Uddin'},
      'branch': {'id': 'b-1', 'code': 'MIR', 'name': {'bn': 'মিরপুর', 'en': 'Mirpur'}},
      'phone': '01700000000',
      'phones': [
        {'number': '01711111111', 'label': 'spouse', 'of': 'customer'},
        {'number': '01722222222', 'label': 'other', 'of': 'guarantor'},
      ],
      'address': {'line': 'বাড়ি ১', 'village': 'কালশী'},
      'location': {'status': 'ok', 'point': {'lat': 23.8, 'lng': 90.4}},
      'payState': payState,
      'status': 'active',
      'totals': {'activeLoans': 1, 'outstandingPoisha': 1200000, 'arrearsPoisha': 200000, 'daysOverdue': 3, 'maturedUnpaid': false, 'nextDueDate': '2026-12-06', 'dueTodayPoisha': 0},
      'loans': [
        {
          'id': 'l-1',
          'loanNo': 'MIR-26-00001',
          'customerId': 'c-1',
          'branchId': 'b-1',
          'status': 'active',
          'outstandingPoisha': 1200000,
          'arrearsPoisha': 200000,
          'maturityDate': '2027-03-01',
          'plan': {'frequency': 'weekly', 'firstDueDate': '2026-12-06', 'instalmentAmountPoisha': 100000},
          'openingReceivablePoisha': 1500000,
          'adjustmentsPoisha': 0,
          'paidPoisha': 300000,
          'takenOn': '2026-08-01',
          'lines': [
            {'seq': 1, 'dueDate': '2026-11-29', 'amountPoisha': 100000, 'paidPoisha': 100000, 'status': 'paid'},
            {'seq': 2, 'dueDate': '2026-12-06', 'amountPoisha': 100000, 'paidPoisha': 0, 'status': 'due'},
          ],
          'version': 2,
        },
      ],
      'version': 4,
    };

void main() {
  late AppDatabase db;
  final h = MfCustomerPullHandler(CustomerPullHandler(() => SyncHandlerRegistry()));
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('an MF customer lands in the customer cache with server figures, pay state, phones (not the guarantor\'s) and search text', () async {
    await h.upsert(db, 'c-1', _customer());
    final c = await (db.select(db.customers)..where((t) => t.serverId.equals('c-1'))).getSingle();
    expect([c.nameBn, c.payState, c.memberNo, c.nidLast4, c.branchCode], ['করিম উদ্দিন', 'missedOne', 'M-17', '4321', 'MIR']);
    expect([c.totalOutstandingPoisha, c.overduePoisha, c.daysOverdue, c.installmentPoisha, c.nextDueDate], [1200000, 200000, 3, 100000, '2026-12-06']);
    expect([c.overdue, c.dueToday, c.lat, c.lng], [true, false, 23.8, 90.4]);
    final phones = jsonDecode(c.phonesJson) as List;
    expect(phones, ['01700000000', '01711111111'], reason: 'the guarantor number is not the member\'s number');
    expect(c.searchText, contains('mir2600001'), reason: 'the loan number finds the member');
    final l = await db.select(db.mfLoans).getSingle();
    expect([l.id, l.loanNo, l.outstandingPoisha, l.instalmentPoisha, l.version], ['l-1', 'MIR-26-00001', 1200000, 100000, 2]);
    // the loan is also a plan with its schedule, so the collect flow and the schedule screen work on it
    final plan = await db.select(db.plans).getSingle();
    expect([plan.erpPlanId, plan.invoiceNo, plan.status, plan.outstandingPoisha, plan.installmentCount, plan.frequency], ['l-1', 'MIR-26-00001', 'active', 1200000, 2, 'weekly']);
    expect((await db.select(db.scheduleLines).get()).map((x) => [x.seq, x.status]), [[1, 'paid'], [2, 'due']]);
  });

  test('a customer change replaces its loans; delete removes the member and loans, never the outbox', () async {
    await h.upsert(db, 'c-1', _customer());
    await db.customStatement("INSERT INTO outbox (mutation_id, entity, op, payload_json, created_at, state) VALUES ('m-1', 'collection', 'create', '{}', 0, 'pending')");
    await h.upsert(db, 'c-1', {..._customer(payState: 'onTrack'), 'loans': <Object>[]});
    expect(await db.select(db.mfLoans).get(), isEmpty);
    expect(await db.select(db.plans).get(), isEmpty, reason: 'a loan that left the payload leaves the plan tables too');
    expect((await db.select(db.customers).getSingle()).payState, 'onTrack');
    await h.delete(db, 'c-1');
    expect(await db.select(db.customers).get(), isEmpty);
    expect((await db.select(db.outbox).get()).single.mutationId, 'm-1');
  });

  test('a loan entity upserts and deletes on its own', () async {
    final l = MfLoanPullHandler();
    await l.upsert(db, 'l-9', {'customerId': 'c-1', 'branchId': 'b-1', 'loanNo': 'X-1', 'status': 'paid_off', 'outstandingPoisha': 0});
    expect((await db.select(db.mfLoans).getSingle()).status, 'paid_off');
    await l.delete(db, 'l-9');
    expect(await db.select(db.mfLoans).get(), isEmpty);
  });
}
