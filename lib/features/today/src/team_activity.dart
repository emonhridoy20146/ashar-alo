import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:drift/drift.dart' show OrderingTerm, ComparableExpr, BooleanExpressionOperators, SimpleSelectStatement;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/settings/ui_prefs.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/time/clock.dart';
import '../../../l10n/app_localizations.dart';
import '../../visits/visits.dart';
import 'today_work_screen.dart' show WorkLedgerRow;

/// What the branch's other staff did on one business day (FR-M-057): their
/// visits, promises, collections and pins, latest first, from the phone's own
/// copy (offline). The user's own work is never in here.
final teamActivityProvider = StreamProvider.family<List<ColleagueActivityRow>, String>((ref, date) => teamActivityOn(ref.watch(databaseProvider), date).watch());

/// The query behind [teamActivityProvider]: one Dhaka business day, latest first.
SimpleSelectStatement<$ColleagueActivitiesTable, ColleagueActivityRow> teamActivityOn(AppDatabase db, String date) {
  final start = businessDayStartUtc(date);
  final end = start.add(const Duration(days: 1));
  return db.select(db.colleagueActivities)
    ..where((t) => t.at.isBiggerOrEqualValue(start) & t.at.isSmallerThanValue(end))
    ..orderBy([(t) => OrderingTerm.desc(t.at)]);
}

/// One line of a colleague's work: the customer leads, then what they did and who did it.
class TeamActivityTile extends ConsumerWidget {
  const TeamActivityTile({super.key, required this.row, required this.customerName});
  final ColleagueActivityRow row;
  final String? customerName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(fmtProvider);
    final l = AppLocalizations.of(context);
    final sem = context.semanticColors;
    final sc = context.statusColors;

    final (IconData icon, StatusStyle style, String title, String by) = switch (row.kind) {
      'visit' => (outcomeIcon(row.outcome ?? 'other'), sem.info, l.timelineVisit(outcomeLabel(l, row.outcome ?? 'other')), l.timelineVisitBy(row.staffName)),
      'promise' => (AloIcons.handshake_rounded, sc.of(AppStatus.promised), l.timelinePromise(f.money(row.amountPoisha ?? 0), row.promisedDate == null ? '' : f.date(row.promisedDate!)), l.timelinePromiseBy(row.staffName)),
      'collection' => (AloIcons.payments_rounded, sc.of(AppStatus.paid), l.timelineCollection(f.money(row.amountPoisha ?? 0)), [l.timelineCollector(row.staffName), if (row.status == 'voided' || row.status == 'resolved_voided') (row.voidedKind == 'admin' ? l.statusVoidedByOffice : l.collectionDeletedTag)].join(' · ')),
      _ => (
        AloIcons.location_on_rounded,
        sem.success,
        switch (row.status) {
          'approved' => l.timelinePinSet,
          'rejected' => l.timelinePinRejected,
          _ => l.timelinePinPending,
        },
        l.timelinePinBy(row.staffName),
      ),
    };
    // The same ledger row as my own work log (design guide §0.3: rows read like a ledger).
    return WorkLedgerRow(
      onTap: row.customerId.isEmpty ? null : () => context.push('/customers/${row.customerId}'),
      time: f.time(row.at),
      icon: icon,
      tone: style,
      title: customerName ?? title,
      meta: [if (customerName != null) title, by].join(' · '),
      amountPoisha: row.kind == 'collection' ? row.amountPoisha : null,
    );
  }
}
