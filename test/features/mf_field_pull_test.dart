import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/features/notes/src/notes.dart';
import 'package:ashar_alo/features/promises/src/promises.dart';
import 'package:ashar_alo/features/visits/src/visits.dart';

/// FR-MF-100…104, 120…124: the MF shapes of visits, notes and promises as the server sends them.
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('a promise with a user-ref createdBy, loanId and paidTowardPoisha lands on my row', () async {
    await PromisePullHandler().upsert(db, 'p-1', {
      'clientId': 'k-1',
      'customerId': 'c-1',
      'loanId': 'l-1',
      'promisedDate': '2026-12-10',
      'promisedAmountPoisha': 50000,
      'paidTowardPoisha': 20000,
      'status': 'partially_kept',
      'attempt': 2,
      'followUpOf': 'p-0',
      'createdBy': {'id': 'u-1', 'name': {'bn': 'রহিম'}, 'employeeCode': 'FS1'},
      'createdAt': '2026-12-04T04:00:00Z',
    });
    final p = await (db.select(db.promises)..where((t) => t.clientId.equals('k-1'))).getSingle();
    expect([p.erpPlanId, p.paidTowardsPoisha, p.status, p.attempt, p.followUpOf], ['l-1', 20000, 'partially_kept', 2, 'p-0']);
  });

  test('a note with createdBy {name{bn}} keeps the author name', () async {
    await NotePullHandler().upsert(db, 'n-1', {
      'clientId': 'nk-1',
      'customerId': 'c-1',
      'category': 'general',
      'text': 'বাড়িতে ছিলেন',
      'createdAt': '2026-12-04T04:00:00Z',
      'createdBy': {'id': 'u-1', 'name': {'bn': 'রহিম'}},
    });
    final n = await (db.select(db.notes)..where((t) => t.clientId.equals('nk-1'))).getSingle();
    expect([n.authorId, n.authorName, n.body], ['u-1', 'রহিম', 'বাড়িতে ছিলেন']);
  });

  test('a visit of mine with a user ref and a geo point is stored with its distance to the pin', () async {
    await VisitPullHandler().upsert(db, 'v-1', {
      'clientId': 'vk-1',
      'customerId': 'c-1',
      'user': {'id': 'u-1', 'name': {'bn': 'রহিম'}, 'employeeCode': 'FS1'},
      'checkInAt': '2026-12-04T04:00:00Z',
      'outcome': 'paid',
      'geo': {'lat': 22.7, 'lng': 90.35, 'accuracyM': 8, 'mock': false, 'at': '2026-12-04T04:00:00Z'},
      'distanceToPinM': 4.4,
      'flags': <String>[],
    });
    final v = await (db.select(db.visits)..where((t) => t.clientId.equals('vk-1'))).getSingle();
    expect([v.outcome, v.lat, v.userId, v.distanceToPinM], ['paid', 22.7, 'u-1', 4]);
  });
}
