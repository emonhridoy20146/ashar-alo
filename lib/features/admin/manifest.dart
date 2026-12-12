import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/permissions/permission_service.dart';
import '../../core/theme/alo_icons.dart';
import '../../l10n/app_localizations.dart';
import 'src/admin_lists.dart';
import 'src/admin_screen.dart' show hasOfficeKey;

/// The Admin tab for holders of an office key (FR-MF-307, ADR-MF-011): dashboard numbers, inbox, staff on duty,
/// broken promises and pin approvals. Everything here is read and decided online; nothing is stored on the phone.
/// Every screen checks its own key and shows "অনুমতি নেই" on a 403.
final FeatureManifest adminManifest = FeatureManifest(
  name: 'admin',
  flag: 'module.reports',
  routes: [
    GoRoute(path: '/admin/inbox', builder: (_, _) => const AdminInboxScreen()),
    GoRoute(path: '/admin/on-duty', builder: (_, _) => const AdminOnDutyScreen()),
    GoRoute(path: '/admin/broken-promises', builder: (_, _) => const AdminBrokenPromisesScreen()),
    GoRoute(path: '/admin/pins', builder: (_, _) => const AdminPinsScreen()),
  ],
  // Design v2: the office is a row under "আরও" (first), only for holders of an office key.
  meEntries: [MeEntryDef(id: 'office', order: 0, visible: (ref) => hasOfficeKey(ref.watch(accessProvider)), builder: (_) => const _OfficeEntry())],
);

class _OfficeEntry extends StatelessWidget {
  const _OfficeEntry();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Card(
      child: ListTile(
        key: const Key('me-office'),
        minTileHeight: 64,
        leading: const Icon(AloIcons.admin_panel_settings_rounded),
        title: Text(l.navOffice),
        trailing: const Icon(AloIcons.chevron_right_rounded),
        onTap: () => context.go('/admin'),
      ),
    );
  }
}
