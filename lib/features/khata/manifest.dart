import 'package:go_router/go_router.dart';

import '../../core/feature/feature_manifest.dart';
import 'src/khata_books.dart';

/// খাতা — the Ledger tab and its books (design guide §3, FR-MF-320, 322…324): the day's money as the officer's own
/// book, the collection sheet by samity, the arrears list and the instalment planner. Everything is read from what
/// is already on the phone (members, today's collections, the shortcuts other features publish); the feature owns
/// no table, no sync handler and no server call. The tab's route (`/khata`) is a shell branch in
/// `lib/app/router.dart`; the books open full-screen above it.
final khataManifest = FeatureManifest(
  name: 'khata',
  routes: [
    GoRoute(path: '/khata/sheet', builder: (_, _) => const CollectionSheetScreen()),
    GoRoute(path: '/khata/sheet/:samityId', builder: (_, s) => SamitySheetScreen(samityId: s.pathParameters['samityId']!)),
    GoRoute(path: '/khata/arrears', builder: (_, _) => const ArrearsScreen()),
    GoRoute(path: '/khata/planner', builder: (_, _) => const PlannerScreen()),
  ],
);
