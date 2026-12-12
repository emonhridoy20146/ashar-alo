import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/theme/tag_colors.dart' show ActionTone;
import '../../core/ui/common.dart';
import '../../l10n/app_localizations.dart';
import 'src/performance_screen.dart';

/// Reports in the app (FR-MF-205): my month (collected, visits, promises kept, attendance). Self-service (no
/// permission key); online with the last month cached. The leaderboard is not in v1 (no server route).
final reportsManifest = FeatureManifest(
  name: 'reports',
  flag: 'module.reports',
  routes: [
    GoRoute(path: '/performance', builder: (_, _) => const PerformanceScreen()),
  ],
  meEntries: [
    MeEntryDef(id: 'performance', order: 12, builder: (_) => const _PerformanceMeEntry()),
  ],
  quickActions: [
    QuickActionDef(id: 'performance', order: 80, icon: AloIcons.insights_rounded, tone: ActionTone.violet, label: (l) => l.performanceBtn, route: '/performance'),
  ],
);

class _PerformanceMeEntry extends ConsumerWidget {
  const _PerformanceMeEntry();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(children: [
        ListTile(
          minTileHeight: 64,
          leading: const Icon(AloIcons.insights_rounded),
          title: Text(l.perfTitle),
          subtitle: Text(l.perfMeSubtitle),
          trailing: const Icon(AloIcons.chevron_right_rounded),
          onTap: () => context.push('/performance'),
        ),
      ]),
    );
  }
}
