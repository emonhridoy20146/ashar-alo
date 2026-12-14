import 'package:flutter_map/flutter_map.dart' show LatLngBounds;
import 'package:go_router/go_router.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/theme/alo_icons.dart';
import '../../core/theme/tag_colors.dart' show ActionTone;
import 'src/offline_area_screen.dart';

/// Customer map (FR-M-006). The tab itself is wired by the app shell. FR-MF-328: the offline area download, from the
/// map (the part in view) and from Settings › Work (around the branch's pins), only when the office allows it.
final mapManifest = FeatureManifest(
  name: 'map',
  flag: 'module.customers',
  routes: [
    GoRoute(path: '/map/offline', builder: (_, s) => OfflineAreaScreen(visible: s.extra is LatLngBounds ? s.extra as LatLngBounds : null)),
  ],
  settingsRows: [
    SettingsRowDef(
      id: 'offline-map',
      section: SettingsSection.work,
      order: 60,
      icon: AloIcons.cloud_download_rounded,
      tone: ActionTone.teal,
      title: (l) => l.offlineMapTitle,
      hint: (l) => l.offlineMapHint,
      route: '/map/offline',
      visible: (ref) => ref.watch(offlineMapAllowedProvider),
    ),
  ],
);
