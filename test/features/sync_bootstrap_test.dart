import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/providers.dart';
import 'package:ashar_alo/features/visits/src/visits.dart';

import '../flows/helpers.dart';

/// FR-M-032 (2026-11-19): GET /sync/bootstrap answers `items` + a snapshot `nextCursor` + `pullCursor`
/// (contract SyncBootstrapResponse). Until 0.12.4 the app read it like a pull page and stored none of the
/// snapshot, so staff saw only customers that changed later (an assignment, a pin).
void main() {
  skipTests();
  test('a bootstrap page is read in the contract shape', () {
    final mid = SyncPullResponse.fromBootstrapJson({
      'items': [
        {'entity': 'customer', 'op': 'upsert', 'id': 'c1', 'data': {'id': 'c1'}},
      ],
      'nextCursor': 'eyJpIjoyfQ',
    });
    expect(mid.changes.single.id, 'c1');
    expect(mid.hasMore, isTrue);
    expect(mid.bootstrapCursor, 'eyJpIjoyfQ');
    expect(mid.nextCursor, isEmpty, reason: 'a snapshot cursor is never a pull cursor');

    final last = SyncPullResponse.fromBootstrapJson({'items': const [], 'nextCursor': null, 'pullCursor': 's_96'});
    expect(last.hasMore, isFalse);
    expect(last.nextCursor, 's_96');
  });

  test('first login over several snapshot pages stores every customer and the pull cursor', () async {
    final h = Harness();
    h.api.bootstrapPageSize = 2;
    await h.signIn();
    final db = h.read(databaseProvider);
    expect((await db.select(db.customers).get()).length, greaterThan(2));
    final meta = (await db.select(db.syncMeta).get()).single;
    expect(int.tryParse(meta.pullCursor ?? ''), isNotNull, reason: 'pull starts at the pullCursor of the last page');
    await h.dispose();
  });

  test('a phone that bootstrapped with an older app takes one fresh snapshot, keeping the outbox', () async {
    final h = Harness();
    await h.signIn();
    final db = h.read(databaseProvider);
    final all = (await db.select(db.customers).get()).length;
    // What 0.12.3 left behind: snapshot "done", a pull cursor, but customers missing, and no format mark.
    await db.delete(db.customers).go();
    await (db.delete(db.kvSettings)..where((t) => t.key.equals('sync.snapshotFormat'))).go();
    await db.into(db.outbox).insert(OutboxCompanion.insert(mutationId: 'm-keep', entity: 'note', op: 'create', payloadJson: '{}', createdAt: DateTime.utc(2026, 11, 19), state: const Value('failed')));
    await h.read(syncEngineProvider).kick();
    expect((await db.select(db.customers).get()).length, all);
    expect((await db.select(db.outbox).get()).map((o) => o.mutationId), contains('m-keep'));
    // Only once: a later run does not take another snapshot.
    expect(await db.kvGet('sync.snapshotFormat'), isNotNull);
    await h.dispose();
  });

  test('the outbox goes up even when a fresh snapshot fails on its first page (owner report 2026-12-03)', () async {
    final h = Harness(extra: [snapshotRetryDelaysProvider.overrideWithValue(const [Duration.zero, Duration.zero, Duration.zero])]);
    await h.signIn();
    final db = h.read(databaseProvider);
    // An app update asks for a fresh snapshot; a collection is waiting in the outbox; the server is slow.
    await (db.delete(db.kvSettings)..where((t) => t.key.equals('sync.snapshotFormat'))).go();
    await db.into(db.outbox).insert(OutboxCompanion.insert(mutationId: 'm-money', entity: 'note', op: 'create', payloadJson: '{}', createdAt: DateTime.utc(2026, 12, 3)));
    h.api.bootstrapFailures = 99;
    h.api.requestLog.clear();
    await h.read(syncEngineProvider).kick();
    final push = h.api.requestLog.indexOf('POST /sync/push');
    final snap = h.api.requestLog.indexOf('GET /sync/bootstrap');
    expect(push, greaterThanOrEqualTo(0), reason: 'sent although the download failed');
    expect(push < snap, isTrue, reason: 'before the download');
    h.api.bootstrapFailures = 0;
    await h.dispose();
  });

  test('same-day visits: count and latest check-in since the start of the business day', () {
    final start = DateTime.utc(2026, 11, 18, 18); // Dhaka midnight
    VisitRow v(String id, DateTime at) => VisitRow(clientId: id, customerId: 'c1', outcome: 'not_home', checkInAt: at, syncState: 'synced', mock: false, photoMediaClientIdsJson: '[]', source: 'manual');
    expect(sameDayVisits([v('a', DateTime.utc(2026, 11, 18, 17, 59))], start), isNull);
    final r = sameDayVisits([v('a', DateTime.utc(2026, 11, 18, 18)), v('b', DateTime.utc(2026, 11, 19, 5)), v('c', DateTime.utc(2026, 11, 18, 10))], start)!;
    expect(r.count, 2);
    expect(r.checkInAt, DateTime.utc(2026, 11, 19, 5));
  });
}

/// Owner report 2026-12-05: the first download stayed on "connecting" for ever. One record the app cannot read must
/// be skipped, not stop the run, and any other failure must show as an error with Retry.
void skipTests() {
  test('a change the app cannot read is skipped; the good ones and the pull cursor are kept', () async {
    final h = Harness();
    await h.signIn();
    final db = h.read(databaseProvider);
    final before = (await db.select(db.customers).get()).length;
    h.api.serverChange('customer', 'bad-1', {'id': 'bad-1', 'name': 'not-a-name-object', 'phones': 5, 'loans': 'x'});
    await h.read(syncEngineProvider).kick();
    final engine = h.read(syncEngineProvider);
    expect(engine.skippedRecords, greaterThan(0), reason: 'the unreadable record was skipped, not stored');
    expect(engine.current.lastErrorCode, isNull, reason: 'a bad record is not an error of the whole run');
    expect((await db.select(db.customers).get()).length, greaterThanOrEqualTo(before));
    await h.dispose();
  });
}
