import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/status_colors.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/common.dart';
import '../../../../core/ui/money_text.dart';
import '../../../../core/ui/status_badge.dart';
import '../../../../l10n/app_localizations.dart';
import 'passbook.dart';
import '../../../../core/ui/paper.dart';

/// "ঋণ" on the customer page (FR-MF-045): each loan of the member with the server's outstanding and arrears
/// (official figures, as last synced), the instalment, the maturity date and the next unpaid instalments.
/// Reads the local table only (offline-first).
class LoansSection extends ConsumerWidget {
  const LoansSection({super.key, required this.customerId});
  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final l = AppLocalizations.of(context);
    return StreamBuilder<List<MfLoanRow>>(
      stream: (db.select(db.mfLoans)..where((x) => x.customerId.equals(customerId))).watch(),
      builder: (context, snap) {
        final loans = snap.data ?? const <MfLoanRow>[];
        if (loans.isEmpty) return const SizedBox.shrink();
        // The host page gives the margin; each loan is one sheet, a page of the passbook (design guide §4.2).
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PassbookHead(l.loansTitle, top: Space.s8),
            for (final loan in loans) _LoanCard(loan: loan),
          ],
        );
      },
    );
  }
}

String loanStatusLabel(AppLocalizations l, String status) => switch (status) {
      'active' => l.loanStatusActive,
      'paid_off' => l.loanStatusPaidOff,
      'closed' => l.loanStatusClosed,
      'written_off' => l.loanStatusWrittenOff,
      'cancelled' => l.loanStatusCancelled,
      _ => status,
    };

/// The next [n] unpaid instalment lines of a loan row (`MfLoan.lines`), oldest first.
List<({String dueDate, int amountPoisha, int paidPoisha})> nextLines(MfLoanRow loan, {int n = 3}) {
  final raw = jsonDecode(loan.dataJson);
  final lines = raw is Map ? raw['lines'] : null;
  if (lines is! List) return const [];
  return [
    for (final x in lines.whereType<Map<String, dynamic>>())
      if (x['status'] != 'paid') (dueDate: x['dueDate'] as String, amountPoisha: (x['amountPoisha'] as num).toInt(), paidPoisha: (x['paidPoisha'] as num?)?.toInt() ?? 0),
  ].take(n).toList();
}

class _LoanCard extends ConsumerWidget {
  const _LoanCard({required this.loan});
  final MfLoanRow loan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final lines = nextLines(loan);
    final live = loan.status == 'active';
    final arrears = context.statusColors.of(AppStatus.overdue).fg;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.cardGap),
      child: AppCard(
        padding: const EdgeInsets.fromLTRB(Space.s16, Space.s12, Space.s16, Space.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(child: Text(loan.loanNo, style: AppTheme.mono(t.titleSmall!))),
              const SizedBox(width: Space.s8),
              // A stamp for a running or paid-off loan; any other state in plain words (no borrowed icon).
              if (live || loan.status == 'paid_off')
                StatusBadge(live ? AppStatus.current : AppStatus.paid, label: loanStatusLabel(l, loan.status), dense: true)
              else
                Text(loanStatusLabel(l, loan.status), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
            ]),
            if (loan.maturityDate != null)
              Text('${l.loanMaturity} · ${f.date(loan.maturityDate!, withYear: true)}', style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            const SizedBox(height: Space.s12),
            // The official outstanding, as last synced: the largest figure of the page.
            Text(l.loanOutstanding, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: MoneyText(loan.outstandingPoisha, style: t.headlineSmall),
            ),
            if (loan.arrearsPoisha > 0 || loan.instalmentPoisha != null) ...[
              const SizedBox(height: Space.s8),
              FigureStrip(closed: true, compact: true, figures: [
                if (loan.instalmentPoisha != null) Figure.text(label: l.loanInstalment, value: f.money(loan.instalmentPoisha!)),
                if (loan.arrearsPoisha > 0) Figure.text(label: l.loanArrears, value: f.money(loan.arrearsPoisha), color: arrears),
              ]),
            ],
            if (lines.isNotEmpty) ...[
              PassbookHead(l.loanNextInstalments, top: Space.s12),
              for (final (i, x) in lines.indexed) ...[
                if (i > 0) const Divider(height: 1),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 40),
                  child: Row(children: [
                    Expanded(child: Text(f.date(x.dueDate, withYear: true), style: AppTheme.tabular(t.bodyMedium!))),
                    const SizedBox(width: Space.s8),
                    MoneyText(x.amountPoisha - x.paidPoisha, style: t.bodyMedium!.copyWith(fontWeight: FontWeight.w600)),
                  ]),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
