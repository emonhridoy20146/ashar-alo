import '../../core/feature/feature_manifest.dart';

/// খাতা — the Ledger tab (design guide §3, FR-MF-320): the day's money as the officer's own book. It reads only what
/// is already on the phone (today's collections, the shortcuts other features publish); it owns no table, no sync
/// handler and no server call. The tab's route (`/khata`) is a shell branch in `lib/app/router.dart`.
const khataManifest = FeatureManifest(name: 'khata');
