import 'package:ashar_alo/core/theme/alo_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/permissions/permission_service.dart';
import '../../../../core/settings/ui_prefs.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../samity/samity.dart';
import '../customer_providers.dart';
import '../domain/customer.dart';

/// FR-MF-230: the member's samity as a small line, "সমিতি কোড · নাম" with a group icon. Nothing for a member without
/// a samity, or for a user without `mf.samity.view`.
class SamityLine extends ConsumerWidget {
  const SamityLine({super.key, required this.customer, this.padTop = true});
  final Customer customer;
  final bool padTop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = Localizations.localeOf(context).languageCode;
    final label = customer.samityLabel(lang);
    if (label == null || !ref.watch(accessProvider.select((a) => a.can(Perm.samityView)))) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(top: padTop ? Space.s4 : 0),
      child: Semantics(
        label: l.samityLineLabel(label),
        excludeSemantics: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AloIcons.groups_rounded, size: 18, color: cs.onSurfaceVariant),
            const SizedBox(width: Space.s4),
            Flexible(child: Text(label, key: const Key('samity-line'), style: Theme.of(context).textTheme.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}

/// The samity chip of the list's filter row (FR-MF-230): opens the picker; says how many samities are picked.
/// Hidden when the user has only one samity (nothing to choose).
class SamityFilterChip extends ConsumerWidget {
  const SamityFilterChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(samityFilterAvailableProvider)) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final f = ref.watch(fmtProvider);
    final picked = ref.watch(effectiveSamityFilterProvider);
    return Padding(
      padding: const EdgeInsets.only(right: Space.s8),
      child: FilterChip(
        key: const Key('samity-filter-chip'),
        selected: picked.isNotEmpty,
        showCheckmark: false,
        avatar: const Icon(AloIcons.groups_rounded, size: 18),
        label: Text(picked.isEmpty ? l.samityFilterLabel : l.samityFilterCount(f.num(picked.length))),
        onSelected: (_) => showSamityPicker(context),
      ),
    );
  }
}

/// Bottom sheet with one checkbox per samity (several can be picked); "সব সমিতি" clears the pick.
Future<void> showSamityPicker(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _SamityPicker(),
    );

class _SamityPicker extends ConsumerWidget {
  const _SamityPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final all = ref.watch(samitiesProvider).value ?? const <Samity>[];
    final picked = ref.watch(effectiveSamityFilterProvider);
    void toggle(String id, bool on) {
      // Read the current pick, not the one this build saw: two quick taps must both count.
      final next = {...ref.read(effectiveSamityFilterProvider)};
      on ? next.add(id) : next.remove(id);
      ref.read(customerSamityFilterProvider.notifier).state = next;
    }

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s8),
              child: Text(l.samityFilterTitle, style: t.titleLarge),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  ListTile(
                    key: const Key('samity-pick-all'),
                    selected: picked.isEmpty,
                    title: Text(l.samityFilterAll, style: t.bodyLarge),
                    trailing: picked.isEmpty ? Icon(AloIcons.check_rounded, color: cs.primary) : null,
                    onTap: () => ref.read(customerSamityFilterProvider.notifier).state = const {},
                  ),
                  for (final s in all) ...[
                    const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
                    CheckboxListTile(
                      key: ValueKey('samity-pick-${s.id}'),
                      value: picked.contains(s.id),
                      title: Text(s.label(lang), style: t.bodyLarge),
                      subtitle: s.active ? null : Text(l.samityInactive, style: t.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
                      onChanged: (v) => toggle(s.id, v ?? false),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.screen, Space.s8, Space.screen, Space.s8),
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(Sizes.primaryButton)),
                child: Text(l.actionDone),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
