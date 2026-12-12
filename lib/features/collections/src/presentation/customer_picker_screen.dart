import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../customers/customers.dart';

/// The dock's collect button without a member → pick one (priorities first). Search first, then the members as
/// ledger rows straight on the paper (design guide §3, §4.3).
class CustomerPickerScreen extends ConsumerStatefulWidget {
  const CustomerPickerScreen({super.key});
  @override
  ConsumerState<CustomerPickerScreen> createState() => _CustomerPickerScreenState();
}

class _CustomerPickerScreenState extends ConsumerState<CustomerPickerScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final f = ref.watch(fmtProvider);
    final all = ref.watch(branchCustomersProvider).value ?? const <Customer>[];
    final today = ref.watch(todayProvider);
    final p = prioritize(all, today, myUserId: ref.watch(myCustomerUserIdProvider));
    final ordered = [...p.promised, ...p.due, ...p.overdue, ...all.where((c) => !p.promised.contains(c) && !p.due.contains(c) && !p.overdue.contains(c))];
    final q = SearchQuery(_q);
    final items = q.isEmpty ? ordered : ordered.where((c) => q.matches(c.row.searchText)).toList();
    return Scaffold(
      appBar: AppBar(toolbarHeight: Sizes.minTarget),
      body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        // The date as a kicker, then the title on the paper.
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(f.date(today, withYear: true), style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
            Semantics(header: true, child: Text(l.collectTitle, style: t.headlineLarge)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s12),
          child: TextField(
            autofocus: true,
            onChanged: (v) => setState(() => _q = v),
            decoration: InputDecoration(hintText: l.customersSearch, prefixIcon: const Icon(AloIcons.search_rounded)),
          ),
        ),
        // The head rule of the ledger page.
        Padding(padding: const EdgeInsets.symmetric(horizontal: Space.screen), child: Container(height: 1.5, color: cs.onSurface)),
        Expanded(
          child: ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(indent: Space.screen, endIndent: Space.screen, height: 1),
            itemBuilder: (_, i) => CustomerTile(customer: items[i], onTap: () => context.pushReplacement('/collect/${items[i].id}')),
          ),
        ),
      ]),
    );
  }
}
