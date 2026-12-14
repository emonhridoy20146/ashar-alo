import '../core/feature/feature_manifest.dart';
import '../core/sync/sync_handlers.dart';
import '../features/attendance/attendance.dart';
import '../features/auth/auth.dart';
import '../features/collections/collections.dart';
import '../features/customers/customers.dart';
import '../features/khata/khata.dart';
import '../features/location/location.dart';
import '../features/map/map.dart';
import '../features/notes/notes.dart';
import '../features/admin/admin.dart';
import '../features/notices/notices.dart';
import '../features/notifications/notifications.dart';
import '../features/onboarding/onboarding.dart';
import '../features/places/places.dart';
import '../features/promises/promises.dart';
import '../features/reports/reports.dart';
import '../features/route/route.dart';
import '../features/samity/samity.dart';
import '../features/settings/settings.dart';
import '../features/sync/sync.dart';
import '../features/today/today.dart';
import '../features/visits/visits.dart';

/// THE list of feature modules (04-architecture §3). Adding a feature =
/// one folder + one line here. Ashar Alo copy of the staff-app list: the Howlader-only features were removed (ADR-MF-010).
List<FeatureManifest> buildFeatureManifests(SyncHandlerRegistry Function() registry) => [
      authManifest,
      onboardingManifest,
      todayManifest,
      noticesManifest,
      adminManifest,
      notificationsManifest,
      customersManifest(registry),
      collectionsManifest,
      visitsManifest,
      notesManifest,
      promisesManifest,
      attendanceManifest,
      locationManifest,
      mapManifest,
      placesManifest,
      samityManifest,
      reportsManifest,
      khataManifest,
      routeManifest,
      syncManifest,
      settingsManifest,
    ];

/// Builds the sync handler registry from all manifests (duplicate
/// entity handlers fail fast at start-up).
SyncHandlerRegistry buildRegistry(List<FeatureManifest> manifests) => SyncHandlerRegistry(
      pull: [for (final m in manifests) ...m.pullHandlers],
      push: [for (final m in manifests) ...m.pushHandlers],
    );
