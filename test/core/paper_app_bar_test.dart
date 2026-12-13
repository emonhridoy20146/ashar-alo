import 'dart:async';

import 'package:ashar_alo/core/ui/paper.dart';
import 'package:ashar_alo/core/ui/back_button.dart';
import 'package:ashar_alo/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// A page opened with nothing under it (a notification, a link) shows a way home, not an empty bar; a pushed page
/// shows the back button.
void main() {
  Future<GoRouter> open(WidgetTester t, {required bool push}) async {
    final router = GoRouter(initialLocation: '/today', routes: [
      GoRoute(path: '/today', builder: (_, _) => const Scaffold(body: Text('home'))),
      GoRoute(path: '/page', builder: (c, _) => Scaffold(appBar: paperAppBar(c), body: const Text('page'))),
    ]);
    await t.pumpWidget(MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('bn'),
    ));
    if (push) {
      unawaited(router.push('/page'));
    } else {
      router.go('/page');
    }
    await t.pumpAndSettle();
    return router;
  }

  testWidgets('opened directly: a home button that goes to Today', (t) async {
    await open(t, push: false);
    expect(find.byType(AppBackButton), findsNothing);
    await t.tap(find.byKey(const Key('paper-home')));
    await t.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('pushed: the back button, no home button', (t) async {
    await open(t, push: true);
    expect(find.byType(AppBackButton), findsOneWidget);
    expect(find.byKey(const Key('paper-home')), findsNothing);
  });
}
