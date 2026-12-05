import 'package:flutter_test/flutter_test.dart';
import 'package:ashar_alo/features/notifications/src/notifications_data.dart';

import 'helpers.dart';

/// FR-MF-185: the notification centre lists the server's notifications, marks them read and says so when the
/// network is gone. Nothing in the list carries a phone number or NID (the server never puts one there).
void main() {
  late Harness h;
  setUp(() => h = Harness());
  tearDown(() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await h.dispose();
  });

  test('lists newest first with the unread count; one read, then all read', () async {
    await h.signIn();
    final svc = h.read(notificationsServiceProvider);
    var p = await svc.load();
    expect(p.error, isNull);
    expect(p.items.map((n) => n.id), ['n-2', 'n-1']);
    expect(p.unread, 2);
    expect(p.items.first.link, '/promises');

    expect(await svc.markRead(ids: ['n-2']), isTrue);
    p = await svc.load();
    expect(p.unread, 1);
    expect(p.items.firstWhere((n) => n.id == 'n-2').read, isTrue);

    expect(await svc.markRead(all: true), isTrue);
    expect((await svc.load()).unread, 0);
  });

  test('offline: the list says so and reading fails without losing anything', () async {
    await h.signIn();
    final svc = h.read(notificationsServiceProvider);
    h.api.offline = true;
    final p = await svc.load();
    expect(p.error, NotificationsError.offline);
    expect(p.items, isEmpty);
    expect(await svc.markRead(ids: ['n-1']), isFalse);
    h.api.offline = false;
    expect((await svc.load()).unread, 2);
  });
}
