import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ashar_alo/app/app.dart';
import 'package:ashar_alo/app/router.dart';
import 'package:ashar_alo/core/api/fake/fake_field_api.dart';
import 'package:ashar_alo/core/permissions/permission_service.dart';
import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:ashar_alo/core/ui/alo_dock.dart';
import 'package:ashar_alo/features/customers/customers.dart';

import 'helpers.dart';

/// FR-MF-307: the fifth tab is there only for an office key, opens on today's numbers and works down to the lists.
void main() {
  Future<void> settle(WidgetTester t, {int rounds = 10}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Harness> open(WidgetTester t, {bool office = false, bool manager = false, List<String> keys = const []}) async {
    final h = Harness();
    if (office) h.api.extraPermissions.addAll(['mf.report.view', 'mf.pin.approve', 'mf.inbox.view']);
    h.api.extraPermissions.addAll(keys);
    await t.runAsync(() => h.signIn(phone: manager ? FakeFieldApi.demoManagerPhone : '01712345678'));
    t.view.physicalSize = const Size(412, 892) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(UncontrolledProviderScope(container: h.container, child: const FieldApp(watchConnectivity: false)));
    await settle(t);
    return h;
  }

  // Design v2 (ADR-MF-020): the dock always has four places and the collect button; the office (FR-MF-307) is a
  // row under "আরও", shown only to holders of an office key.
  Finder dockPlaces() => find.descendant(of: find.byType(AloDock), matching: find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('dock-place-')));

  testWidgets('a field user has four places in the dock and no Admin under More', (t) async {
    await open(t);
    expect(dockPlaces(), findsNWidgets(4));
    expect(find.text('অ্যাডমিন'), findsNothing);
    await t.tap(find.text('আরও').last);
    await settle(t);
    expect(find.text('অ্যাডমিন'), findsNothing);
    expect(find.byKey(const Key('me-office')), findsNothing);
  });

  testWidgets('an office user gets the Admin entry under More with today\'s numbers, and the pin list decides online', (t) async {
    final h = await open(t, office: true);
    expect(dockPlaces(), findsNWidgets(4));
    await t.tap(find.text('আরও').last);
    await settle(t);
    await t.tap(find.byKey(const Key('me-office')));
    await settle(t);
    expect(find.text('আজ আদায়'), findsOneWidget);
    expect(find.text('আদায়ের দ্বন্দ্ব'), findsOneWidget);

    await t.tap(find.text('পিন অনুমোদন').last);
    await settle(t);
    // The member (from the phone's list) and who asked.
    expect(find.text('সজীব আহমেদ'), findsOneWidget);
    await t.tap(find.text('অনুমোদন'));
    await settle(t);
    expect(find.text('কোনো পিন বদল অপেক্ষায় নেই'), findsOneWidget);
    expect(find.text('পিন অনুমোদন হয়েছে'), findsOneWidget);
    expect(h.api.adminPins.single['status'], 'approved');
  });

  // ── Manager audit (2026-12-14): the demo branch manager walks every office screen. ──

  Future<void> go(WidgetTester t, Harness h, String route) async {
    h.read(routerProvider).go(route);
    await settle(t);
  }

  testWidgets('the demo manager sees every office list with demo rows, members named from the phone', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin');
    for (final label in ['ইনবক্স', 'ডিউটিতে কর্মী', 'কথা রাখেননি', 'পিন অনুমোদন']) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    // The as-of line is the business day of the answer, not a fixed demo date.
    expect(find.textContaining('পর্যন্ত'), findsOneWidget);

    final c1006 = (await t.runAsync(() => h.read(customerRepositoryProvider).getOne('c-1006')))!;
    final c1013 = (await t.runAsync(() => h.read(customerRepositoryProvider).getOne('c-1013')))!;
    await go(t, h, '/admin/broken-promises');
    expect(find.text(c1006.row.nameBn), findsOneWidget);
    expect(find.textContaining('সজীব আহমেদ'), findsOneWidget);
    await go(t, h, '/admin/pins');
    expect(find.text(c1013.row.nameBn), findsOneWidget);
    await go(t, h, '/admin/on-duty');
    expect(find.text('সজীব আহমেদ FS-021'), findsOneWidget);
    expect(find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'ব্যাটারি 71%'), findsOneWidget);
  });

  testWidgets('"open customer" on a pin lands on the member page, not "not found"', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin/pins');
    await t.tap(find.text('গ্রাহক খুলুন'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/c-1013');
    expect(find.text('পাতাটি পাওয়া যায়নি'), findsNothing);
  });

  testWidgets('an inbox item opens its page when the app has one; a decision is sent once and told', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin/inbox');
    // ib-2 has no link: its row is not a tap.
    await t.tap(find.text('কর্মীর GPS বন্ধ'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin/inbox');
    await t.tap(find.text('কথা রাখেননি'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/c-1006');

    await go(t, h, '/admin/inbox');
    await t.tap(find.text('নিষ্পত্তি').first);
    await settle(t);
    expect(find.text('নিষ্পত্তি হয়েছে'), findsOneWidget);
    expect(find.text('কর্মীর GPS বন্ধ'), findsOneWidget);
    expect(h.api.adminInbox.firstWhere((i) => i['id'] == 'ib-1')['status'], 'resolved');
  });

  testWidgets('a pin decision cannot be sent twice; one decided elsewhere says so in Bangla and leaves the list', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin/pins');
    // Another manager decided it meanwhile.
    h.api.adminPins.single['status'] = 'approved';
    await t.tap(find.byKey(const Key('pin-approve')));
    // While it is sent, both decisions wait.
    await t.pump();
    expect(t.widget<FilledButton>(find.byKey(const Key('pin-approve'))).onPressed, isNull);
    expect(t.widget<OutlinedButton>(find.byKey(const Key('pin-reject'))).onPressed, isNull);
    await t.tap(find.byKey(const Key('pin-approve')), warnIfMissed: false);
    await settle(t);
    expect(h.api.adminPinDecisions, ['pp-1']);
    expect(find.text('এটি আর পাওয়া যাচ্ছে না। হয়তো আগেই নিষ্পত্তি হয়েছে, অথবা আপনার শাখার বাইরে।'), findsOneWidget);
    expect(find.text('কোনো পিন বদল অপেক্ষায় নেই'), findsOneWidget);
  });

  testWidgets('a refused decision (403) says "not allowed" in Bangla, not a generic error', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin/pins');
    h.api.adminForbidden = true;
    await t.tap(find.byKey(const Key('pin-reject')));
    await settle(t);
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
    expect(h.api.adminPins.single['status'], 'pending');
  });

  testWidgets('a count opens its list only for a holder of that key', (t) async {
    final h = await open(t, keys: ['mf.report.view']);
    await go(t, h, '/admin');
    expect(find.text('অপেক্ষমাণ পিন'), findsOneWidget);
    await t.tap(find.text('অপেক্ষমাণ পিন'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin');
    // Broken promises: field staff hold mf.promise.view, so that count opens.
    await t.tap(find.text('কথা রাখেননি').first);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin/broken-promises');
  });

  testWidgets('an office key that opens nothing here says so instead of a blank page', (t) async {
    final h = await open(t, keys: ['mf.attendance.view']);
    // Only the attendance key, none of the lists' keys (an office role without mf.promise.view).
    h.read(accessProvider.notifier).set(permissions: ['mf.attendance.view']);
    await go(t, h, '/admin');
    expect(find.text('আপনার অনুমতিতে এখানে দেখার মতো কোনো তালিকা নেই।'), findsOneWidget);
  });

  testWidgets('a field officer sent to an office list by a link is told "not allowed", and has no office row', (t) async {
    final h = await open(t);
    await go(t, h, '/admin/pins');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
    expect(find.byKey(const Key('pin-approve')), findsNothing);
    expect(h.api.adminPinDecisions, isEmpty);
  });

  testWidgets('a link with no page shows a Bangla page with a way home', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin/no-such-list');
    expect(find.text('পাতাটি পাওয়া যায়নি'), findsWidgets);
    expect(find.text('Page Not Found'), findsNothing);
    await t.tap(find.byKey(const Key('not-found-home')));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/today');
  });

  // ── Each office list behind its own key and module flag (2026-12-14): reports off hides only the numbers. ──

  void flagsOff(Harness h, List<String> off) {
    final a = h.read(accessProvider);
    h.read(accessProvider.notifier).set(flags: {...a.flags, for (final f in off) f: false});
  }

  Future<bool> officeEntryShown(WidgetTester t, Harness h) async {
    await go(t, h, '/me');
    return find.byKey(const Key('me-office')).evaluate().isNotEmpty;
  }

  testWidgets('reports off: the office stays, with pins and inbox; only today\'s numbers are gone', (t) async {
    final h = await open(t, manager: true);
    flagsOff(h, ['module.reports']);
    expect(await officeEntryShown(t, h), isTrue);
    await go(t, h, '/admin');
    expect(find.text('আজ আদায়'), findsNothing);
    expect(find.text('আদায়ের দ্বন্দ্ব'), findsOneWidget);
    for (final label in ['ইনবক্স', 'পিন অনুমোদন', 'ডিউটিতে কর্মী', 'কথা রাখেননি']) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text('আপনার অনুমতিতে এখানে দেখার মতো কোনো তালিকা নেই।'), findsNothing);
    await t.tap(find.text('পিন অনুমোদন'));
    await settle(t);
    expect(find.byKey(const Key('pin-approve')), findsOneWidget);
  });

  testWidgets('one module off hides only its own list, and its page says "not allowed"', (t) async {
    final h = await open(t, manager: true);
    flagsOff(h, ['module.inbox', 'module.customers']);
    await go(t, h, '/admin');
    expect(find.text('আজ আদায়'), findsOneWidget);
    expect(find.text('ইনবক্স'), findsNothing);
    expect(find.text('পিন অনুমোদন'), findsNothing);
    expect(find.text('ডিউটিতে কর্মী'), findsOneWidget);
    // The pins count stays a plain figure: its list is off.
    await t.tap(find.text('অপেক্ষমাণ পিন'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin');
    await go(t, h, '/admin/inbox');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
  });

  testWidgets('every office module off: no office entry, even for a manager', (t) async {
    final h = await open(t, manager: true);
    expect(await officeEntryShown(t, h), isTrue);
    flagsOff(h, ['module.reports', 'module.inbox', 'module.location', 'module.customers', 'module.collections']);
    expect(await officeEntryShown(t, h), isFalse);
  });

  testWidgets('a field officer has no office entry, though broken promises are open to them', (t) async {
    final h = await open(t);
    expect(h.read(accessProvider).can('mf.promise.view'), isTrue);
    expect(await officeEntryShown(t, h), isFalse);
  });

  testWidgets('pin approval alone, reports off: the office entry is there', (t) async {
    final h = await open(t, keys: ['mf.pin.approve']);
    flagsOff(h, ['module.reports']);
    expect(await officeEntryShown(t, h), isTrue);
  });

  // ── Collection conflicts (GET /mf/collections/conflicts, mf.collection.resolve). ──

  testWidgets('the conflicts count opens the list: members from the phone, amount, why, who and when; a tap opens the member', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin');
    await t.tap(find.text('আদায়ের দ্বন্দ্ব').first);
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin/conflicts');
    final c1008 = (await t.runAsync(() => h.read(customerRepositoryProvider).getOne('c-1008')))!;
    final c1004 = (await t.runAsync(() => h.read(customerRepositoryProvider).getOne('c-1004')))!;
    expect(find.text(c1008.row.nameBn), findsOneWidget);
    expect(find.text(c1004.row.nameBn), findsOneWidget);
    expect(find.textContaining('ঋণ আগেই বন্ধ ছিল'), findsOneWidget);
    expect(find.textContaining('নেওয়ার সময় কর্মীর শাখার বাইরে ছিল'), findsOneWidget);
    expect(find.textContaining('সজীব আহমেদ'), findsOneWidget);
    expect(find.textContaining('অ্যাডমিন-ওয়েবে'), findsOneWidget);
    expect(find.textContaining(RegExp(r'অ্যাডমিন · [২2]$')), findsOneWidget);
    await t.tap(find.text(c1008.row.nameBn));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/customers/c-1008');
  });

  testWidgets('conflicts: empty, offline and refused (403) each say so in Bangla', (t) async {
    final h = await open(t, manager: true);
    for (final c in h.api.adminConflicts) {
      c['status'] = 'resolved_applied';
    }
    await go(t, h, '/admin/conflicts');
    expect(find.text('সিদ্ধান্তের অপেক্ষায় কোনো আদায় নেই'), findsOneWidget);
    expect(find.textContaining('অ্যাডমিন-ওয়েবে'), findsNothing);

    h.api.adminForbidden = true;
    await go(t, h, '/today');
    await go(t, h, '/admin/conflicts');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);

    h.api.adminForbidden = false;
    h.api.offline = true;
    await go(t, h, '/today');
    await go(t, h, '/admin/conflicts');
    expect(find.text('ইন্টারনেট লাগবে। সংযোগ পেলে আবার চেষ্টা করুন।'), findsOneWidget);
  });

  testWidgets('conflicts are not asked for without mf.collection.resolve or with collections off', (t) async {
    final h = await open(t, keys: ['mf.report.view']);
    await go(t, h, '/admin');
    expect(find.text('আদায়ের দ্বন্দ্ব'), findsOneWidget);
    await t.tap(find.text('আদায়ের দ্বন্দ্ব'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin');
    await go(t, h, '/admin/conflicts');
    expect(find.text('এটি দেখার বা করার অনুমতি আপনার নেই।'), findsOneWidget);
  });

  testWidgets('collections off: no conflicts link, and the count does not open', (t) async {
    final h = await open(t, manager: true);
    await go(t, h, '/admin');
    expect(find.byIcon(AloIcons.sync_problem_rounded), findsOneWidget);
    flagsOff(h, ['module.collections']);
    await go(t, h, '/today');
    await go(t, h, '/admin');
    expect(find.byIcon(AloIcons.sync_problem_rounded), findsNothing);
    await t.tap(find.text('আদায়ের দ্বন্দ্ব'));
    await settle(t);
    expect(h.read(routerProvider).state.uri.path, '/admin');
  });
}
