import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/ui/common.dart';
import '../../l10n/app_localizations.dart';
import 'src/notifications_screen.dart';

/// The notification centre (FR-MF-185): what the server told me in the last 90 days. Push bodies never carry a
/// phone number or NID, so nothing here does either. Read online (the list is the server's), with
/// "ইন্টারনেট প্রয়োজন" when there is no network; the pushes themselves arrive without the screen.
final notificationsManifest = FeatureManifest(
  name: 'notifications',
  flag: 'module.notifications',
  routes: [GoRoute(path: '/notifications', builder: (_, _) => const NotificationsScreen())],
  meEntries: [MeEntryDef(id: 'notifications', order: 5, builder: (_) => const _NotificationsMeEntry())],
);

class _NotificationsMeEntry extends ConsumerWidget {
  const _NotificationsMeEntry();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return AppCard(
      padding: EdgeInsets.zero,
      onTap: () => context.push('/notifications'),
      child: ListTile(
        minTileHeight: 64,
        leading: const Icon(AloIcons.notifications_rounded),
        title: Text(l.notifTitle),
        subtitle: Text(l.notifMeSubtitle),
        trailing: const Icon(AloIcons.chevron_right_rounded),
      ),
    );
  }
}
