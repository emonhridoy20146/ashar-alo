import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/features/promises/src/promises.dart';

/// A promise is recorded against a loan: the server refuses one without `loanId` ("a loan of this customer is
/// required"). The phone picks the member's active loan, and a promise an older version queued without one is
/// completed before the next push, under the same mutationId (CLAUDE.md §2.3).
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> loan(String id, String customerId, String status, {String? maturity}) => db.into(db.mfLoans).insert(MfLoansCompanion.insert(
        id: id,
        customerId: customerId,
        branchId: 'b1',
        loanNo: 'LN-$id',
        status: status,
        maturityDate: Value(maturity),
        dataJson: '{}',
      ));

  Future<void> queued(String mutationId, String customerId, String state, {String? loanId}) => db.into(db.outbox).insert(OutboxCompanion.insert(
        mutationId: mutationId,
        entity: 'promise',
        op: 'create',
        payloadJson: jsonEncode({'clientId': mutationId, 'customerId': customerId, 'promisedDate': '2026-12-10', 'promisedAmountPoisha': 100000, 'loanId': ?loanId}),
        createdAt: DateTime.utc(2026, 12, 6),
        state: Value(state),
        attempts: const Value(3),
        lastError: const Value('rejected'),
      ));

  test('the active loan is chosen: not a closed one, the one maturing first', () async {
    await loan('l-old', 'c1', 'paid_off', maturity: '2026-01-01');
    await loan('l-late', 'c1', 'active', maturity: '2027-06-01');
    await loan('l-soon', 'c1', 'active', maturity: '2026-12-31');
    await loan('l-other', 'c2', 'active');
    expect(await activeLoanIdFor(db, 'c1'), 'l-soon');
    expect(await activeLoanIdFor(db, 'c2'), 'l-other');
    expect(await activeLoanIdFor(db, 'c3'), isNull, reason: 'no active loan: the sheet says so and does not save');
  });

  test('a refused promise without loanId is completed and queued again under the same mutationId', () async {
    await loan('l-1', 'c1', 'active');
    await queued('m-0000001', 'c1', 'failed');
    await PromisePushHandler().beforePush(db);
    final row = await (db.select(db.outbox)..where((t) => t.mutationId.equals('m-0000001'))).getSingle();
    expect(row.state, 'pending');
    expect(row.attempts, 0);
    expect(row.lastError, isNull);
    expect((jsonDecode(row.payloadJson) as Map)['loanId'], 'l-1');
    expect((jsonDecode(row.payloadJson) as Map)['clientId'], 'm-0000001', reason: 'the idempotency key is never regenerated');
  });

  test('a promise with a loan, one already sent, and one whose member has no active loan stay as they are', () async {
    await loan('l-1', 'c1', 'active');
    await queued('m-0000002', 'c1', 'failed', loanId: 'l-explicit');
    await queued('m-0000003', 'c9', 'failed');
    await queued('m-0000004', 'c1', 'done');
    await PromisePushHandler().beforePush(db);
    final byId = {for (final r in await db.select(db.outbox).get()) r.mutationId: r};
    expect((jsonDecode(byId['m-0000002']!.payloadJson) as Map)['loanId'], 'l-explicit');
    expect(byId['m-0000002']!.state, 'failed', reason: 'a refusal for another reason is not touched');
    expect(byId['m-0000003']!.state, 'failed', reason: 'still visible in Problems');
    expect((jsonDecode(byId['m-0000003']!.payloadJson) as Map).containsKey('loanId'), isFalse);
    expect(byId['m-0000004']!.state, 'done');
  });
}
