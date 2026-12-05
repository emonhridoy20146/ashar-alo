import 'package:go_router/go_router.dart';

import '../../core/feature/feature_manifest.dart';
import 'src/admin_lists.dart';

/// The Admin tab for holders of an office key (FR-MF-307, ADR-MF-011): dashboard numbers, inbox, staff on duty,
/// broken promises and pin approvals. Everything here is read and decided online; nothing is stored on the phone.
/// Every screen checks its own key and shows "অনুমতি নেই" on a 403.
final adminManifest = FeatureManifest(
  name: 'admin',
  flag: 'module.reports',
  routes: [
    GoRoute(path: '/admin/inbox', builder: (_, _) => const AdminInboxScreen()),
    GoRoute(path: '/admin/on-duty', builder: (_, _) => const AdminOnDutyScreen()),
    GoRoute(path: '/admin/broken-promises', builder: (_, _) => const AdminBrokenPromisesScreen()),
    GoRoute(path: '/admin/pins', builder: (_, _) => const AdminPinsScreen()),
  ],
);
