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

  // Every office module on, as the server's flag snapshot sends them (`mf.` already taken off).
  const allOn = {'module.reports': true, 'module.inbox': true, 'module.location': true, 'module.promises': true, 'module.customers': true, 'module.collections': true};
  AccessSnapshot snap(Set<String> keys, {List<String> off = const []}) => AccessSnapshot(permissions: keys, flags: {...allOn, for (final f in off) f: false});

  test('the tab opens for any office list the user can see, and for nobody else', () {
    expect(hasOfficeKey(snap({'mf.collection.record', 'mf.visit.record', 'mf.promise.view'})), isFalse);
    expect(hasOfficeKey(snap({'mf.inbox.view'})), isTrue);
    expect(hasOfficeKey(snap({'mf.pin.approve'})), isTrue);
    expect(hasOfficeKey(snap({'mf.collection.resolve'})), isTrue);
    expect(hasOfficeKey(snap({'mf.location.view'})), isTrue);
    expect(hasOfficeKey(snap({'mf.report.view'})), isTrue);
    expect(hasOfficeKey(const AccessSnapshot()), isFalse);
  });

  test('each office list has its own key and flag: reports off hides only the numbers', () {
    const manager = {'mf.report.view', 'mf.inbox.view', 'mf.location.view', 'mf.promise.view', 'mf.pin.approve', 'mf.collection.resolve', 'mf.collection.view'};
    final noReports = snap(manager, off: ['module.reports']);
    expect(OfficeList.reports.allows(noReports), isFalse);
    expect([for (final x in OfficeList.values) if (x.allows(noReports)) x], [OfficeList.inbox, OfficeList.onDuty, OfficeList.brokenPromises, OfficeList.pins, OfficeList.conflicts, OfficeList.collections]);
    expect(hasOfficeKey(noReports), isTrue);
    // Each module turns off its own list only.
    for (final (lists, flag) in [([OfficeList.inbox], 'module.inbox'), ([OfficeList.onDuty], 'module.location'), ([OfficeList.brokenPromises], 'module.promises'), ([OfficeList.pins], 'module.customers'), ([OfficeList.conflicts, OfficeList.collections], 'module.collections')]) {
      final a = snap(manager, off: [flag]);
      expect([for (final x in OfficeList.values) if (!x.allows(a)) x], lists, reason: flag);
    }
    // FR-MF-329: today's collections alone (every officer holds mf.collection.view) do not open the office.
    expect(hasOfficeKey(snap({'mf.collection.view'})), isFalse);
    // All office modules off: nothing opens the office, even for a manager.
    expect(hasOfficeKey(snap(manager, off: allOn.keys.toList())), isFalse);
    // Only the flag left on for a list the user cannot see: still nothing.
    expect(hasOfficeKey(snap({'mf.pin.approve'}, off: ['module.customers'])), isFalse);
  });

  test('overview, inbox, on duty, broken promises and pins read the office answers', () async {
    await h.signIn();
    final s = h.read(adminServiceProvider);
    final o = (await s.overview()).data!;
    expect((o['collections'] as Map)['todayPoisha'], 1250000);
    expect(o['pinsWaiting'], 1);
    expect((await s.inbox()).data!.map((i) => i['id']), ['ib-1', 'ib-2']);
    // Three staff on duty in the demo (FR-MF-330): one fresh, one on a break with a poor fix, one without a point.
    expect((await s.onDuty()).data!.length, 3);
    expect((await s.brokenPromises()).data!.single['id'], 'pr-9');
    expect((await s.pendingPins()).data!.single['id'], 'pp-1');
    expect((await s.conflicts()).data!.map((c) => c['id']), ['mc-1', 'mc-2']);
    expect(o['conflicts'], 2);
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
