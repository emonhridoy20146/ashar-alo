import 'package:go_router/go_router.dart';

import '../../core/feature/feature_manifest.dart';
import '../../core/permissions/permission_service.dart';
import '../../core/theme/alo_icons.dart';
import '../../l10n/app_localizations.dart';
import 'src/khata_books.dart';
import 'src/statement_screen.dart';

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
    GoRoute(path: '/khata/statement/:customerId', builder: (_, s) => StatementScreen(customerId: s.pathParameters['customerId']!)),
  ],
  // FR-MF-326: the member's statement, from the member page's actions.
  customerActions: [
    CustomerActionDef(
      id: 'statement',
      order: 80,
      permission: Perm.customerView,
      icon: AloIcons.receipt_long_rounded,
      label: (c) => AppLocalizations.of(c).stmtAction,
      onTap: (c, ref, x) => c.push('/khata/statement/${x.customerId}'),
    ),
  ],
);
