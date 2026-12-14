import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/core/permissions/permission_service.dart';
import 'package:ashar_alo/features/admin/admin.dart';
import 'package:ashar_alo/features/admin/src/admin_data.dart';
import 'package:ashar_alo/features/customers/customers.dart';

import 'helpers.dart';

/// FR-MF-307: the Admin tab is for holders of an office key, reads and decides online, and says plainly when it
/// cannot (offline, not allowed). Nothing from it is stored on the phone.
void main() {
  late Harness h;
  setUp(() => h = Harness());
  tearDown(() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await h.dispose();
  });

  test('the tab opens for any office key and for nobody else', () {
    expect(hasOfficeKey(const AccessSnapshot(permissions: {'mf.collection.record', 'mf.visit.record'})), isFalse);
    expect(hasOfficeKey(const AccessSnapshot(permissions: {'mf.inbox.view'})), isTrue);
    expect(hasOfficeKey(const AccessSnapshot(permissions: {'mf.pin.approve'})), isTrue);
    expect(hasOfficeKey(const AccessSnapshot()), isFalse);
  });

  test('overview, inbox, on duty, broken promises and pins read the office answers', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    final o = (await s.overview()).data!;
    expect((o['collections'] as Map)['todayPoisha'], 1250000);
    expect(o['pinsWaiting'], 1);
    expect((await s.inbox()).data!.map((i) => i['id']), ['ib-1', 'ib-2']);
    expect((await s.onDuty()).data!.length, 2);
    expect((await s.brokenPromises()).data!.single['id'], 'pr-9');
    expect((await s.pendingPins()).data!.single['id'], 'pp-1');
  });

  test('resolving an inbox item and deciding a pin change the next read', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    expect((await s.resolveInbox('ib-1')).error, isNull);
    expect((await s.inbox()).data!.map((i) => i['id']), ['ib-2']);
    expect((await s.decidePin('pp-1', approve: false, reason: 'x')).error, isNull);
    expect((await s.pendingPins()).data, isEmpty);
    expect((await s.overview()).data!['pinsWaiting'], 0);
  });

  test('offline and not-allowed are told apart, and nothing is lost', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    h.api.offline = true;
    expect((await s.overview()).error, AdminError.offline);
    expect((await s.decidePin('pp-1', approve: true)).error, AdminError.offline);
    h.api.offline = false;
    h.api.adminForbidden = true;
    expect((await s.inbox()).error, AdminError.forbidden);
    h.api.adminForbidden = false;
    expect((await s.pendingPins()).data, hasLength(1));
  });

  test('an item decided elsewhere answers 404 and is told apart as gone, not as a failure', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    expect((await s.decidePin('pp-1', approve: true)).error, isNull);
    expect((await s.decidePin('pp-1', approve: false, reason: 'x')).error, AdminError.notFound);
    expect((await s.resolveInbox('ib-1')).error, isNull);
    expect((await s.resolveInbox('ib-1')).error, AdminError.notFound);
    expect(h.api.adminPins.single['status'], 'approved', reason: 'the late reject changed nothing');
  });

  test('the demo office rows point at members that are on the phone', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    final ids = {
      for (final p in (await s.pendingPins()).data!) p['customerId'],
      for (final p in (await s.brokenPromises()).data!) p['customerId'],
    };
    for (final id in ids) {
      expect(await h.read(customerRepositoryProvider).getOne(id as String), isNotNull, reason: id);
    }
  });
}
