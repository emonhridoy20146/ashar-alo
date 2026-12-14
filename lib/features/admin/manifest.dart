import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/permissions/permission_service.dart';
import '../../core/theme/alo_icons.dart';
import '../../core/ui/paper.dart';
import '../../l10n/app_localizations.dart';
import 'src/admin_lists.dart';
import 'src/admin_screen.dart' show OfficeList, hasOfficeKey;

/// The Admin tab for holders of an office key (FR-MF-307, ADR-MF-011): dashboard numbers, inbox, staff on duty,
/// broken promises and pin approvals. Everything here is read and decided online; nothing is stored on the phone.
/// Every screen checks its own key and module flag ([OfficeList]) and shows "অনুমতি নেই" on a 403. The feature has no
/// flag of its own: turning `mf.module.reports` off hides only today's numbers, not pins, inbox or the other lists.
final FeatureManifest adminManifest = FeatureManifest(
  name: 'admin',
  routes: [
    GoRoute(path: '/admin/inbox', builder: (_, _) => const AdminInboxScreen()),
    GoRoute(path: '/admin/on-duty', builder: (_, _) => const AdminOnDutyScreen()),
    GoRoute(path: '/admin/on-duty/map', builder: (_, _) => const AdminOnDutyMapScreen()),
    GoRoute(path: '/admin/collections', builder: (_, _) => const AdminCollectionsTodayScreen()),
    GoRoute(path: '/admin/broken-promises', builder: (_, _) => const AdminBrokenPromisesScreen()),
    GoRoute(path: '/admin/pins', builder: (_, _) => const AdminPinsScreen()),
    GoRoute(path: '/admin/conflicts', builder: (_, _) => const AdminConflictsScreen()),
  ],
  // Design v2: the office is a row under "আরও" (first), only when the user can see at least one office list.
  meEntries: [MeEntryDef(id: 'office', order: 0, visible: (ref) => hasOfficeKey(ref.watch(accessProvider)), builder: (_) => const _OfficeEntry())],
);

class _OfficeEntry extends StatelessWidget {
  const _OfficeEntry();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return LedgerRow(key: const Key('me-office'), icon: AloIcons.admin_panel_settings_rounded, title: l.navOffice, onTap: () => context.go('/admin'));
  }
}
