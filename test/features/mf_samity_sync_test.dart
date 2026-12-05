import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/core/sync/sync_engine.dart';
import 'package:ashar_alo/core/sync/sync_handlers.dart';
import 'package:ashar_alo/features/customers/src/data/customer_repository.dart';
import 'package:ashar_alo/features/customers/src/data/mf_pull.dart';
import 'package:ashar_alo/features/customers/src/domain/customer.dart';
import 'package:ashar_alo/features/samity/src/samity_data.dart';

/// FR-MF-230 (contract 1.77.0): samities arrive from the MF server, members carry their samity, and a scope tombstone
/// never touches unsent work. Fake names and codes only.
void main() {
  late AppDatabase db;
  final samity = SamityPullHandler();
  final customers = MfCustomerPullHandler(CustomerPullHandler(() => SyncHandlerRegistry()));
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Map<String, dynamic> dto(String id, {String code = 'S-01', String bn = 'উত্তর পাড়া', String? en = 'North Para', bool active = true, String? note}) => {
        'id': id,
        'branchId': 'b-1',
        'code': code,
        'name': {'bn': bn, 'en': ?en},
        'note': ?note,
        'active': active,
      };

  Map<String, dynamic> member(String id, {Object? samityId = 'sm-1', Object? samityObj = _same, bool withKeys = true}) => {
        'id': id,
        'code': 'AA-$id',
        'name': {'bn': 'করিম উদ্দিন', 'en': 'Karim Uddin'},
        'branch': {'id': 'b-1', 'code': 'MIR', 'name': {'bn': 'মিরপুর'}},
        'payState': 'onTrack',
        'totals': {'outstandingPoisha': 100000},
        if (withKeys) 'samityId': samityId,
        if (withKeys) 'samity': identical(samityObj, _same) ? (samityId == null ? null : {'id': samityId, 'code': 'S-01', 'name': {'bn': 'উত্তর পাড়া', 'en': 'North Para'}}) : samityObj,
        'version': 1,
      };

  test('a samity from the server is stored with its names, note and active flag; a second pull updates it', () async {
    await samity.upsert(db, 'sm-1', dto('sm-1', note: 'মঙ্গলবার'));
    var row = await (db.select(db.samities)..where((t) => t.id.equals('sm-1'))).getSingle();
    expect([row.branchId, row.code, row.nameBn, row.nameEn, row.note, row.active], ['b-1', 'S-01', 'উত্তর পাড়া', 'North Para', 'মঙ্গলবার', true]);
    await samity.upsert(db, 'sm-1', dto('sm-1', bn: 'নতুন নাম', en: null, active: false));
    final all = await db.select(db.samities).get();
    expect(all, hasLength(1));
    row = all.single;
    expect([row.nameBn, row.nameEn, row.note, row.active], ['নতুন নাম', null, null, false]);
    expect(Samity(row).label('en'), 'S-01 · নতুন নাম', reason: 'English falls back to Bangla');
  });

  test('samity is a bootstrap stage right after branch', () {
    expect(BootstrapProgress.stages.take(2), ['branch', 'samity']);
    expect(SamityPullHandler().entity, 'samity');
  });

  test('a member keeps the samity code and names the server sent, and its search text finds the code and the name', () async {
    await customers.upsert(db, 'c-1', member('c-1'));
    final c = await (db.select(db.customers)..where((t) => t.serverId.equals('c-1'))).getSingle();
    expect([c.samityId, c.samityCode, c.samityNameBn, c.samityNameEn], ['sm-1', 'S-01', 'উত্তর পাড়া', 'North Para']);
    final cust = Customer(c);
    expect(cust.samityLabel('bn'), 'S-01 · উত্তর পাড়া');
    expect(cust.samityLabel('en'), 'S-01 · North Para');
    expect(SearchQuery('s-01').matches(c.searchText), isTrue, reason: 'the code finds the member');
    expect(SearchQuery('north').matches(c.searchText), isTrue);
    expect(SearchQuery('s-02').matches(c.searchText), isFalse);
  });

  test('a member whose samity is null has none; a payload without the keys keeps the samity the phone has', () async {
    await customers.upsert(db, 'c-2', member('c-2'));
    await customers.upsert(db, 'c-2', member('c-2', withKeys: false));
    var c = await (db.select(db.customers)..where((t) => t.serverId.equals('c-2'))).getSingle();
    expect([c.samityId, c.samityCode], ['sm-1', 'S-01'], reason: 'an older server omits the keys');
    await customers.upsert(db, 'c-2', member('c-2', samityId: null));
    c = await (db.select(db.customers)..where((t) => t.serverId.equals('c-2'))).getSingle();
    expect([c.samityId, c.samityCode, c.samityNameBn, c.samityNameEn], [null, null, null, null]);
    expect(Customer(c).samityLabel('bn'), isNull);
  });

  test('a scope tombstone removes the samity and the members, but never an unsent mutation, collection or Problems item', () async {
    await samity.upsert(db, 'sm-1', dto('sm-1'));
    await samity.upsert(db, 'sm-2', dto('sm-2', code: 'S-02'));
    await customers.upsert(db, 'c-3', member('c-3'));
    await db.into(db.outbox).insert(OutboxCompanion.insert(mutationId: 'm-pending', entity: 'collection', op: 'create', payloadJson: '{"customerId":"c-3"}', createdAt: DateTime.utc(2026, 12, 5)));
    await db.into(db.outbox).insert(OutboxCompanion.insert(mutationId: 'm-failed', entity: 'note', op: 'create', payloadJson: '{"customerId":"c-3"}', createdAt: DateTime.utc(2026, 12, 5), state: const Value('failed')));

    await samity.delete(db, 'sm-1', reason: 'scope');
    await customers.delete(db, 'c-3', reason: 'scope');

    expect((await db.select(db.samities).get()).map((r) => r.id), ['sm-2'], reason: 'only the samity that left the scope goes');
    expect(await db.select(db.customers).get(), isEmpty);
    final ob = await db.select(db.outbox).get();
    expect(ob.map((r) => [r.mutationId, r.state]), unorderedEquals([['m-pending', 'pending'], ['m-failed', 'failed']]));
    // A tombstone for a samity the phone never had is harmless.
    await samity.delete(db, 'sm-missing');
  });

  test('the samity filter: empty shows everyone, a pick shows only those members, several picks add up, no samity matches none', () async {
    for (final (id, sm) in [('c-a', 'sm-1'), ('c-b', 'sm-2'), ('c-c', null)]) {
      await customers.upsert(db, id, member(id, samityId: sm, samityObj: sm == null ? null : {'id': sm, 'code': 'S-0${sm.substring(3)}', 'name': {'bn': 'সমিতি $sm'}}));
    }
    final all = [for (final r in await db.select(db.customers).get()) Customer(r)];
    List<String> ids(Set<String> f) => [for (final c in applyQuery(all, today: '2026-12-05', samityIds: f)) c.id]..sort();
    expect(ids({}), ['c-a', 'c-b', 'c-c']);
    expect(ids({'sm-1'}), ['c-a']);
    expect(ids({'sm-1', 'sm-2'}), ['c-a', 'c-b']);
    expect(ids({'sm-9'}), isEmpty);
    expect(matchesSamity(all.firstWhere((c) => c.id == 'c-c'), {'sm-1'}), isFalse);
    // The filter combines with the search.
    expect([for (final c in applyQuery(all, today: '2026-12-05', search: 's-02', samityIds: {'sm-1', 'sm-2'})) c.id], ['c-b']);
  });

  test('user json carries samityIds (empty when the server sends none)', () {
    final u = ApiUser.fromJson({'id': 'u-1', 'name': {'bn': 'কর্মী'}, 'role': 'field_staff', 'branchIds': ['b-1'], 'samityIds': ['sm-1', 'sm-2']});
    expect(u.samityIds, ['sm-1', 'sm-2']);
    expect(ApiUser.fromJson(u.toJson()).samityIds, ['sm-1', 'sm-2']);
    expect(ApiUser.fromJson({'id': 'u-2', 'name': {'bn': 'কর্মী'}}).samityIds, isEmpty);
  });
}

const _same = Object();
