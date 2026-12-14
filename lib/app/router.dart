import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/feature/feature_manifest.dart';
import '../core/providers.dart';
import '../core/theme/alo_icons.dart';
import '../core/ui/common.dart';
import '../core/ui/paper.dart';
import '../l10n/app_localizations.dart';
import '../features/admin/admin.dart';
import '../features/auth/auth.dart';
import '../features/customers/customers.dart';
import '../features/khata/khata.dart';
import '../features/map/map.dart';
import '../features/onboarding/onboarding.dart';
import '../features/settings/settings.dart';
import '../features/today/today.dart';
import 'shell.dart';

/// Gate screens chosen by the session stage (never navigated to by hand).
const _gate = {
  SessionStage.loading: '/splash',
  SessionStage.signedOut: '/login',
  SessionStage.mustChangePassword: '/change-password',
  SessionStage.needsPin: '/pin/setup',
  SessionStage.needsConsent: '/consent',
  SessionStage.needsPrimer: '/primer',
  SessionStage.needsBootstrap: '/bootstrap',
  SessionStage.locked: '/pin',
};

/// Pure redirect rule (unit-tested): where should [location] go?
String? redirectFor({required SessionStage stage, required bool upgradeRequired, required String location}) {
  if (upgradeRequired && stage != SessionStage.loading) return location == '/update' ? null : '/update';
  final gate = _gate[stage];
  if (gate != null) return location == gate ? null : gate;
  // Ready: leave gate screens for Today.
  if (_gate.values.contains(location) || location == '/update' || location == '/') return '/today';
  return null;
}

class _RouterRefresh extends ChangeNotifier {
  void ping() => notifyListeners();
}

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh();
  ref.listen(sessionProvider.select((s) => s.stage), (_, _) => refresh.ping());
  ref.listen(upgradeRequiredProvider, (_, _) => refresh.ping());
  final manifests = ref.read(featureManifestsProvider);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: refresh,
    // A link the app has no page for (an old notification, an inbox link of a newer server): a Bangla page with a
    // way home, never go_router's English "Page Not Found".
    errorBuilder: (_, _) => const NotFoundScreen(),
    redirect: (context, state) => redirectFor(
      stage: ref.read(sessionProvider).stage,
      upgradeRequired: ref.read(upgradeRequiredProvider),
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/change-password', builder: (_, _) => const ChangePasswordScreen()),
      GoRoute(path: '/pin/setup', builder: (_, _) => const PinScreen(setup: true)),
      GoRoute(path: '/pin', builder: (_, _) => const PinScreen(setup: false)),
      GoRoute(path: '/consent', builder: (_, _) => const ConsentScreen()),
      GoRoute(path: '/primer', builder: (_, _) => const PermissionsPrimerScreen()),
      GoRoute(path: '/bootstrap', builder: (_, _) => const BootstrapScreen()),
      GoRoute(path: '/update', builder: (_, _) => const UpdateRequiredScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/today', builder: (_, _) => const TodayScreen()),
          ]),
          StatefulShellBranch(routes: [GoRoute(path: '/customers', builder: (_, _) => const CustomerListScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/map', builder: (_, _) => const CustomerMapScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/me', builder: (_, _) => const MeScreen())]),
          // The Admin tab (FR-MF-307): only shown for holders of an office key; the branch itself is always there.
          StatefulShellBranch(routes: [GoRoute(path: '/admin', builder: (_, _) => const AdminScreen())]),
          // খাতা, the Ledger tab (design guide §3). Last, so the older branches keep their indexes.
          StatefulShellBranch(routes: [GoRoute(path: '/khata', builder: (_, _) => const KhataScreen())]),
        ],
      ),
      // Feature routes open full-screen above the tab shell.
      for (final m in manifests) ...m.routes,
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

/// The page for a link that opens nothing in the app: the paper head, the empty-state horizon and the way back to
/// Today (the app bar's home button does the same).
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: paperAppBar(context),
      body: ListView(children: [
        PageHead(title: l.pageNotFoundTitle),
        EmptyState(
          icon: AloIcons.signpost_rounded,
          title: l.pageNotFoundBody,
          body: '',
          action: FilledButton(key: const Key('not-found-home'), onPressed: () => GoRouter.of(context).go('/today'), child: Text(l.pageNotFoundHome)),
        ),
      ]),
    );
  }
}
