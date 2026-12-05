import '../../core/feature/feature_manifest.dart';
import '../../core/permissions/permission_service.dart';
import 'src/samity_data.dart';

/// Samity (FR-MF-230, contract 1.77.0): the cluster list the server scopes to the user. The app only shows it:
/// the customer list and page say which samity a member is in and the list filters by it (that UI lives in the
/// customers feature, which reads this feature's barrel). Creating or editing samities is office work in admin-web
/// (`mf.samity.manage`); the app has no screen for it (ADR-MF-017). No flag: the server has none for samities.
final samityManifest = FeatureManifest(
  name: 'samity',
  flag: null,
  permissions: const [Perm.samityView],
  pullHandlers: [SamityPullHandler()],
);
