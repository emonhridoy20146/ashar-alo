import 'package:material_ui/material_ui.dart';

import '../theme/alo_icons.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';
import 'back_button.dart';

/// Building blocks of the "খাতা ও আলো" pages (design guide §2.6) that more than one feature draws: the page head
/// on the paper, the plain app bar that only carries the back arrow, ledger-row skeletons, the ruled figure strip
/// and the paper surfaces that float over a map.

/// A plain app bar: the back arrow (when there is a page under this one) and optional actions. No title, no
/// colour: the page's name is the [PageHead] on the paper.
PreferredSizeWidget paperAppBar(BuildContext context, {List<Widget>? actions}) => AppBar(
      automaticallyImplyLeading: false,
      leading: Navigator.of(context).canPop() ? const AppBackButton() : null,
      leadingWidth: Sizes.minTarget + Space.s16 + Space.s8,
      actions: actions,
    );

/// How a page opens: a kicker line (date / count / branch) and a large Anek title on the paper, with an optional
/// line under it.
class PageHead extends StatelessWidget {
  const PageHead({super.key, required this.title, this.kicker, this.below, this.root = false, this.padding});
  final String title;
  final String? kicker;

  /// A line or a mark under the title (a member's code, a status).
  final Widget? below;

  /// A root tab uses the larger headline.
  final bool root;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: padding ?? EdgeInsets.fromLTRB(Space.screen, root ? Space.s12 : Space.s4, Space.screen, Space.s16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (kicker != null && kicker!.isNotEmpty)
          Text(kicker!, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
        Semantics(header: true, child: Text(title, style: root ? t.headlineLarge : t.headlineMedium, maxLines: 3, overflow: TextOverflow.ellipsis)),
        if (below != null) ...[const SizedBox(height: Space.s4), below!],
      ]),
    );
  }
}

/// Loading: ledger rows drawn as bars on the paper, never a spinner in the middle of a blank page.
class LedgerSkeleton extends StatelessWidget {
  const LedgerSkeleton({super.key, this.rows = 4});
  final int rows;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    return ExcludeSemantics(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < rows; i++) ...[
          if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s20),
            child: Row(children: [
              bar(28, 28),
              const SizedBox(width: Space.s16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [bar(i.isEven ? 160 : 120, 14), const SizedBox(height: Space.s8), bar(96, 10)]),
              ),
              bar(64, 16),
            ]),
          ),
        ],
      ]),
    );
  }
}

/// One figure of a [FigureStrip]: a small label and its value in tabular display type.
class Figure {
  const Figure({required this.label, required this.value, this.onTap, this.key});
  final String label;

  /// Usually a `Text` or a `MoneyText`; drawn in tabular `titleLarge` and scaled down to fit its cell.
  final Widget value;
  final VoidCallback? onTap;
  final Key? key;
}

/// 2–3 figures side by side under an ink rule, divided by vertical hairlines (replaces KPI card grids).
class FigureStrip extends StatelessWidget {
  const FigureStrip({super.key, required this.figures, this.heavyTop = true});
  final List<Figure> figures;

  /// The ink rule on top (off when the strip continues another one).
  final bool heavyTop;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    Widget cell(Figure f, bool first) {
      final body = Padding(
        // The first figure starts on the page margin, under the rule's left end.
        padding: EdgeInsetsDirectional.fromSTEB(first ? 0 : Space.s12, Space.s12, Space.s8, Space.s12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(f.label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis)),
            if (f.onTap != null) Icon(AloIcons.chevron_right_rounded, size: 16, color: cs.onSurfaceVariant),
          ]),
          const SizedBox(height: Space.s2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: DefaultTextStyle(style: AppTheme.tabular(t.titleLarge!), maxLines: 1, child: f.value),
          ),
        ]),
      );
      return Expanded(
        child: f.onTap == null
            ? KeyedSubtree(key: f.key, child: body)
            : Semantics(button: true, child: InkWell(key: f.key, onTap: f.onTap, child: ConstrainedBox(constraints: const BoxConstraints(minHeight: Sizes.minTarget), child: body))),
      );
    }

    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(height: heavyTop ? 1.5 : 1, color: heavyTop ? cs.onSurface : cs.outlineVariant),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, f) in figures.indexed) ...[if (i > 0) VerticalDivider(width: 1, color: cs.outlineVariant), cell(f, i == 0)],
        ]),
      ),
    ]);
  }
}

/// A round paper button that floats over a map (the locate button): paper, a hairline edge and the `dock` shadow.
/// Not a Material FAB.
class PaperRoundButton extends StatelessWidget {
  const PaperRoundButton({super.key, required this.icon, required this.tooltip, required this.onPressed, this.busy = false});
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Shows a small spinner in place of the icon.
  final bool busy;

  static const size = 52.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        enabled: onPressed != null,
        label: tooltip,
        excludeSemantics: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.surface,
            border: Border.all(color: cs.outlineVariant),
            boxShadow: Shadows.of(Theme.of(context).brightness, Shadows.dock),
          ),
          child: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: SizedBox.square(
                dimension: size,
                child: Center(
                  child: busy
                      ? SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2, color: cs.primary))
                      : Icon(icon, size: 24, color: onPressed == null ? cs.outline : cs.primary),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A paper surface that floats over a map (the controls on top, the sheet of the picked member): paper, a hairline
/// edge and one of the two shadows. Content inside is rows; never a card in it.
class PaperPlate extends StatelessWidget {
  const PaperPlate({super.key, required this.child, this.borderRadius = Radii.brXl, this.shadow = Shadows.dock, this.color});
  final Widget child;
  final BorderRadius borderRadius;
  final List<BoxShadow> shadow;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? cs.surface,
        borderRadius: borderRadius,
        border: Border.all(color: cs.outlineVariant),
        boxShadow: Shadows.of(Theme.of(context).brightness, shadow),
      ),
      child: ClipRRect(borderRadius: borderRadius, child: Material(type: MaterialType.transparency, child: child)),
    );
  }
}

/// The sheet that sits under a map in a column (set a pin, move a place): paper with a rounded cap that overlaps
/// the map's foot and throws the `lift` shadow up onto it. The cap is [overlap] high; anything at the bottom of the
/// map (a locate button, the attribution) keeps that much room.
class MapFootSheet extends StatelessWidget {
  const MapFootSheet({super.key, required this.child});
  final Widget child;

  static const overlap = Radii.xxl;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Stack(clipBehavior: Clip.none, children: [
      Positioned(
        left: 0,
        right: 0,
        top: -overlap,
        height: overlap + 1,
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(Radii.xxl)),
              border: Border(top: BorderSide(color: cs.outlineVariant)),
              boxShadow: Shadows.of(Theme.of(context).brightness, Shadows.lift),
            ),
            child: Center(
              child: Container(width: 44, height: 5, decoration: BoxDecoration(color: cs.outlineVariant, borderRadius: const BorderRadius.all(Radius.circular(Radii.full)))),
            ),
          ),
        ),
      ),
      Material(color: cs.surface, child: child),
    ]);
  }
}
