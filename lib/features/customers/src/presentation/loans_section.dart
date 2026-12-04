import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/providers.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/money_text.dart';
import '../../../../l10n/app_localizations.dart';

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
    final t = Theme.of(context).textTheme;
    return StreamBuilder<List<MfLoanRow>>(
      stream: (db.select(db.mfLoans)..where((x) => x.customerId.equals(customerId))).watch(),
      builder: (context, snap) {
        final loans = snap.data ?? const <MfLoanRow>[];
        if (loans.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, Space.s12, Space.screen, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.loansTitle, style: t.titleMedium),
              const SizedBox(height: Space.s8),
              for (final loan in loans) _LoanCard(loan: loan),
            ],
          ),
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
    Widget row(String label, Widget value) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(children: [Expanded(child: Text(label, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant))), value]),
        );
    return Card(
      margin: const EdgeInsets.only(bottom: Space.s8),
      child: Padding(
        padding: const EdgeInsets.all(Space.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(child: Text(loan.loanNo, style: t.titleSmall)),
              Text(loanStatusLabel(l, loan.status), style: t.labelLarge),
            ]),
            const SizedBox(height: Space.s4),
            row(l.loanOutstanding, MoneyText(loan.outstandingPoisha, style: AppTheme.tabular(t.titleSmall!))),
            if (loan.arrearsPoisha > 0) row(l.loanArrears, MoneyText(loan.arrearsPoisha, style: AppTheme.tabular(t.bodyMedium!))),
            if (loan.instalmentPoisha != null) row(l.loanInstalment, MoneyText(loan.instalmentPoisha!, style: AppTheme.tabular(t.bodyMedium!))),
            if (loan.maturityDate != null) row(l.loanMaturity, Text(f.date(loan.maturityDate!), style: t.bodyMedium)),
            if (lines.isNotEmpty) ...[
              const SizedBox(height: Space.s8),
              Text(l.loanNextInstalments, style: t.labelLarge),
              for (final x in lines)
                row(f.date(x.dueDate), MoneyText(x.amountPoisha - x.paidPoisha, style: AppTheme.tabular(t.bodyMedium!))),
            ],
          ],
        ),
      ),
    );
  }
}
