import 'package:go_router/go_router.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/permissions/permission_service.dart';
import '../../core/theme/alo_icons.dart';
import '../../core/theme/tag_colors.dart' show ActionTone;
import 'src/route_sheet_screen.dart';

/// আজকের রুট — the day's route sheet (FR-MF-327): today's due members, nearest first from the officer's position
/// while on duty. Reads only what is on the phone (members, pins, today's collections); owns no table, no sync
/// handler and no server call. Its quick action is the entry on Today and, through the Ledger's books, on খাতা.
final routeManifest = FeatureManifest(
  name: 'route',
  flag: 'module.customers',
  permissions: const [Perm.customerView],
  routes: [GoRoute(path: '/route', builder: (_, _) => const RouteSheetScreen())],
  quickActions: [
    QuickActionDef(
      id: 'route',
      order: 7,
      icon: AloIcons.signpost_rounded,
      tone: ActionTone.teal,
      label: (l) => l.routeTitle,
      route: '/route',
      permission: Perm.customerView,
    ),
  ],
);
