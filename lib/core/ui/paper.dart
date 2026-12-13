import 'package:material_ui/material_ui.dart';

import '../theme/alo_icons.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';

/// The opening of a page (design guide §2.6 "Root header"): a kicker line in ink-2 and a large Anek title, straight
/// on the paper. Under a plain [AppBar] (back arrow only) or at the top of a root tab.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.kicker, this.body, this.padding = const EdgeInsets.fromLTRB(Space.screen, Space.s4, Space.screen, Space.s16)});
  final String title;
  final String? kicker;

  /// One sentence under the title.
  final String? body;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: padding,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (kicker != null && kicker!.isNotEmpty) Text(kicker!, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
        Semantics(header: true, child: Text(title, style: t.headlineLarge)),
        if (body != null && body!.isNotEmpty) ...[
          const SizedBox(height: Space.s4),
          Text(body!, style: t.bodyLarge!.copyWith(color: cs.onSurfaceVariant)),
        ],
      ]),
    );
  }
}

/// One ledger row (design guide §0.3 rule 4): a mark, the title with one meta line, then a value / stamp and a chevron
/// when it opens something. It has no box of its own: rows sit on the paper (or in one sheet) divided by [LedgerRule].
class LedgerRow extends StatelessWidget {
  const LedgerRow({super.key, required this.title, this.icon, this.iconColor, this.subtitle, this.value, this.trailing, this.onTap, this.danger = false, this.mono = false, this.inset = Space.screen});
  final IconData? icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;

  /// A short value at the right, in ink-2 (tabular).
  final String? value;

  /// Drawn after [value], before the chevron (a stamp, a count, a switch).
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;
  final bool mono;

  /// Side margin: [Space.screen] on the paper, less inside a sheet.
  final double inset;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: Sizes.row2),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: inset, vertical: Space.s12),
        child: Row(children: [
          if (icon != null) ...[
            Icon(icon, size: 24, color: danger ? cs.error : (iconColor ?? cs.primary)),
            const SizedBox(width: Space.s16),
          ],
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(title, style: t.bodyLarge!.copyWith(fontWeight: FontWeight.w600, color: danger ? cs.error : null)),
              if (subtitle != null && subtitle!.isNotEmpty) Text(subtitle!, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
          if (value != null) ...[
            const SizedBox(width: Space.s8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Space.s64 * 2),
              child: Text(
                value!,
                style: (mono ? AppTheme.mono(t.labelLarge!) : AppTheme.tabular(t.labelLarge!)).copyWith(color: cs.onSurfaceVariant),
                textAlign: TextAlign.end,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
          if (trailing != null) ...[const SizedBox(width: Space.s8), trailing!],
          if (onTap != null) ...[const SizedBox(width: Space.s4), Icon(AloIcons.chevron_right_rounded, size: 20, color: cs.onSurfaceVariant)],
        ]),
      ),
    );
    return onTap == null ? row : InkWell(onTap: onTap, child: row);
  }
}

/// The hairline between two ledger rows, inset from the leading edge.
class LedgerRule extends StatelessWidget {
  const LedgerRule({super.key, this.indent = Space.screen, this.endIndent = 0});
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) => Divider(height: 1, indent: indent, endIndent: endIndent);
}

/// Children with a [LedgerRule] between each two.
class LedgerRows extends StatelessWidget {
  const LedgerRows({super.key, required this.children, this.indent = Space.screen, this.endIndent = 0});
  final List<Widget> children;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) LedgerRule(indent: indent, endIndent: endIndent),
          children[i],
        ],
      ]);
}

/// 2–3 figures in one ruled strip divided by vertical rules (design guide §2.6 `FigureStrip`): an ink rule above,
/// a hairline below. Replaces KPI tiles.
class FigureStrip extends StatelessWidget {
  const FigureStrip({super.key, required this.figures, this.heavyTop = true});
  final List<(String label, String value)> figures;

  /// The 1.5 dp ink rule above (off when the strip follows another strip).
  final bool heavyTop;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      if (heavyTop) Container(height: 1.5, color: cs.onSurface),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (var i = 0; i < figures.length; i++) ...[
            if (i > 0) VerticalDivider(width: 1, color: cs.outlineVariant),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(i == 0 ? 0 : Space.s12, Space.s12, Space.s8, Space.s12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(figures[i].$1, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: Space.s2),
                  FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: Text(figures[i].$2, style: AppTheme.tabular(t.titleLarge!), maxLines: 1)),
                ]),
              ),
            ),
          ],
        ]),
      ),
      Container(height: 1, color: cs.outlineVariant),
    ]);
  }
}

/// Loading: ledger-row skeletons (design guide §2.6 "States") instead of a spinner on a blank page.
class RowSkeletons extends StatelessWidget {
  const RowSkeletons({super.key, this.rows = 3, this.inset = Space.screen});
  final int rows;
  final double inset;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    return ExcludeSemantics(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: inset),
        child: Column(children: [
          for (var i = 0; i < rows; i++) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.s20),
              child: Row(children: [bar(24, 24), const SizedBox(width: Space.s16), Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: bar(150, 16))), bar(56, 16)]),
            ),
          ],
        ]),
      ),
    );
  }
}
