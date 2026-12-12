import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/feature/feature_manifest.dart';
import '../core/location/gps_status.dart';
import '../core/providers.dart';
import '../core/settings/ui_prefs.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/tokens.dart';
import '../core/ui/brand.dart';
import '../core/ui/alo_dock.dart';
import 'status_pill.dart';
import '../core/ui/exit_confirm.dart';
import '../core/permissions/permission_service.dart';
import '../features/admin/admin.dart';
import '../l10n/app_localizations.dart';

/// Dock order → shell branch. Branches keep their old indexes (0 Today, 1 Customers, 2 Map, 3 More, 4 Office,
/// 5 Ledger); the map and the office are reached from inside Customers and More and light up their parent.
const _dockBranches = [0, 1, 5, 3];
int _dockIndexOf(int branch) => switch (branch) { 0 => 0, 1 || 2 => 1, 5 => 2, _ => 3 };

/// The signed-in frame (design guide §3): a quiet status row on the paper, the tab's page, and the floating dock
/// with the collect button in its centre. No coloured top bar, no Material navigation bar, no FAB.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final problems = (ref.watch(failedCountProvider).value ?? 0) + (ref.watch(openConflictCountProvider).value ?? 0);
    final alertCount = ref.watch(alertsProvider).length;
    final access = ref.watch(accessProvider);
    // The office branch (4) only for holders of an office key; anyone else who lands there goes to Today.
    final branch = shell.currentIndex == 4 && !hasOfficeKey(access) ? 0 : shell.currentIndex;
    final canCollect = access.flag('module.collections') && access.can(Perm.collectionRecord);
    void go(int b) => shell.goBranch(b, initialLocation: b == shell.currentIndex);

    final scaffold = Scaffold(
      extendBody: true,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Space.s16, Space.s4, Space.s8, 0),
              child: Row(children: [
                const Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: StatusPill())),
                const GpsStatusIcon(),
                IconButton(
                  icon: Badge(isLabelVisible: alertCount > 0, label: Text(f.num(alertCount)), child: const Icon(AloIcons.notifications_rounded)),
                  onPressed: () => context.push('/alerts'),
                  tooltip: l.alertsTitle,
                ),
              ]),
            ),
          ),
          // The row above already sits below the status bar; without this the screens' own app bars would leave
          // that gap a second time. The Builder reads the MediaQuery *inside* this Scaffold's body, which has the
          // keyboard inset already taken off.
          Expanded(child: Builder(builder: (context) => MediaQuery.removePadding(context: context, removeTop: true, child: shell))),
        ],
      ),
      bottomNavigationBar: AloDock(
        selected: _dockIndexOf(branch),
        onSelected: (i) => go(_dockBranches[i]),
        onCollect: canCollect ? () => context.push('/collect') : null,
        collectLabel: l.actionCollect,
        collectA11y: l.dockCollectA11y,
        items: [
          AloDockItem(icon: AloIcons.today_outlined, activeIcon: AloIcons.today_rounded, label: l.navToday),
          AloDockItem(icon: AloIcons.people_alt_outlined, activeIcon: AloIcons.people_alt_rounded, label: l.navCustomers),
          AloDockItem(icon: AloIcons.receipt_long_outlined, activeIcon: AloIcons.receipt_long_rounded, label: l.navKhata),
          AloDockItem(icon: AloIcons.more_horiz_rounded, activeIcon: AloIcons.more_horiz_rounded, label: l.navMore, badge: problems > 0 ? f.num(problems) : null),
        ],
      ),
    );
    // Back from the map or the office returns to the tab they belong to; back from a tab's root asks before
    // closing the app.
    if (branch == 2 || branch == 4) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) shell.goBranch(branch == 2 ? 1 : 3);
        },
        child: scaffold,
      );
    }
    return ExitConfirmScope(child: scaffold);
  }
}

/// Paper, the mark, and the sun rising once.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return Scaffold(
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: reduce ? 1 : 0, end: 1),
          duration: reduce ? Duration.zero : Motion.slow,
          curve: Motion.emphasized,
          builder: (_, v, child) => Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 12 * (1 - v)), child: child)),
          child: const Padding(padding: EdgeInsets.symmetric(horizontal: Space.s32), child: BrandMark(size: 64)),
        ),
      ),
    );
  }
}

/// Thin ribbon on every screen in demo mode so nobody mistakes sample data
/// for real money.
class DemoRibbon extends ConsumerWidget {
  const DemoRibbon({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(envProvider).isDemo) return child;
    final l = AppLocalizations.of(context);
    return Banner(
      message: l.demoBanner.split(' ').first,
      location: BannerLocation.topEnd,
      color: Lamp.light,
      textStyle: const TextStyle(fontFamily: AppTheme.fontFamily, fontFamilyFallback: AppTheme.fontFallback, fontSize: 10, fontWeight: FontWeight.w700, color: Lamp.ink),
      child: child,
    );
  }
}

