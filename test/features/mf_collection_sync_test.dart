import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/api/api_models.dart';
import 'package:ashar_alo/core/db/app_database.dart';
import 'package:ashar_alo/features/collections/src/data/collection_repository.dart';

/// FR-MF-070..074: the phone's own collection and what the MF server answers.
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> local(String id) => db.into(db.collections).insert(CollectionsCompanion.insert(
        clientId: id,
        customerId: 'c-1',
        customerName: 'করিম',
        customerCode: 'AA-1',
        amountPoisha: 50000,
        method: 'cash',
        receiptNo: 'AA-MIR-FS1-261204-0001',
        recordedAt: DateTime.utc(2026, 12, 4, 4),
        deviceTime: DateTime.utc(2026, 12, 4, 4),
        businessDate: '2026-12-04',
      ));
  OutboxRow mut(String id) => OutboxRow(mutationId: id, entity: 'collection', op: 'create', payloadJson: '{}', dependsOnJson: '[]', createdAt: DateTime.utc(2026, 12, 4), state: 'pending', attempts: 0);

  test('receipt block: the MF block drops the day from the prefix and numbers come out as prefix-YYMMDD-0001', () {
    final b = ReceiptBlockDto.fromJson({'prefix': 'AA-MIR-FS1-261204', 'fromSeq': 1, 'toSeq': 100}, businessDate: '2026-12-04');
    expect([b.prefix, b.from, b.to, b.businessDate], ['AA-MIR-FS1', 1, 100, '2026-12-04']);
  });

  test('pull of an MF collection I made: status, conflict code and resolution land on my row', () async {
    await local('k-1');
    await CollectionPullHandler().upsert(db, 's-1', {
      'clientId': 'k-1',
      'customerId': 'c-1',
      'collector': {'id': 'u-1', 'name': {'bn': 'রহিম'}},
      'status': 'resolved_applied',
      'flags': ['same_day_repeat'],
      'conflictCode': 'LOAN_CLOSED',
      'resolution': {'action': 'apply_to_loan', 'note': 'reopened'},
      'amountPoisha': 50000,
      'method': 'cash',
      'receiptNo': 'AA-MIR-FS1-261204-0001',
      'recordedAt': '2026-12-04T04:00:00Z',
    });
    final c = await (db.select(db.collections)..where((t) => t.clientId.equals('k-1'))).getSingle();
    expect([c.serverId, c.status, c.conflictCode, c.resolutionText], ['s-1', 'resolved_applied', 'LOAN_CLOSED', 'apply_to_loan: reopened']);
  });

  test('a void by the office reaches the phone with who and why; a phone without the row takes the collection from the server', () async {
    await CollectionPullHandler().upsert(db, 's-2', {
      'clientId': 'k-2',
      'customerId': 'c-9',
      'collector': {'id': 'me', 'name': {'bn': 'আমি'}},
      'status': 'voided',
      'void': {'by': {'id': 'mgr', 'name': {'bn': 'ব্যবস্থাপক'}}, 'at': '2026-12-04T06:00:00Z', 'reason': 'wrong amount'},
      'amountPoisha': 20000,
      'method': 'cash',
      'receiptNo': 'AA-MIR-FS1-261204-0002',
      'recordedAt': '2026-12-04T05:00:00Z',
      'deviceTime': '2026-12-04T05:00:00Z',
      'businessDate': '2026-12-04',
    });
    final c = await (db.select(db.collections)..where((t) => t.clientId.equals('k-2'))).getSingle();
    expect([c.status, c.voidedKind, c.voidedByName, c.voidedReason, c.amountPoisha], ['voided', 'admin', 'ব্যবস্থাপক', 'wrong amount', 20000]);
  });

  test('push result: applied = received here and synced; a conflict keeps its code; nothing is deleted', () async {
    await local('k-3');
    await CollectionPushHandler().onResult(db, mut('k-3'), const SyncPushResult(mutationId: 'k-3', result: 'applied', entityId: 's-3', status: 'applied'));
    var c = await (db.select(db.collections)..where((t) => t.clientId.equals('k-3'))).getSingle();
    expect([c.status, c.syncState, c.serverId], ['received', 'synced', 's-3']);
    await CollectionPushHandler().onResult(db, mut('k-3'), const SyncPushResult(mutationId: 'k-3', result: 'conflict', entityId: 's-3', conflictCode: 'LOAN_CLOSED', conflictMessage: I18nText(bn: 'ঋণ বন্ধ')));
    c = await (db.select(db.collections)..where((t) => t.clientId.equals('k-3'))).getSingle();
    expect([c.status, c.conflictCode], ['conflict', 'LOAN_CLOSED']);
  });
}
