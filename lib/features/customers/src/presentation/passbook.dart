import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/ui/dashed_border.dart';

/// The building blocks of the member page drawn as a passbook (design guide §4.1, §4.2): ruled heads, a strip of
/// figures between two rules, hairlines between rows and notes in the margin. Nothing here is a bordered card.

/// A ledger column head without side padding, for a section that already sits inside the page margin: a small
/// label in ink-2, an optional trailing mark, and a rule running to the edge.
class PassbookHead extends StatelessWidget {
  const PassbookHead(this.title, {super.key, this.trailing, this.top = Space.s24});
  final String title;
  final Widget? trailing;
  final double top;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: Space.s8),
      child: Row(children: [
        Flexible(child: Semantics(header: true, child: Text(title, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)))),
        const SizedBox(width: Space.s12),
        Expanded(child: Container(height: 1, color: cs.outlineVariant)),
        if (trailing != null) ...[const SizedBox(width: Space.s12), trailing!],
      ]),
    );
  }
}

/// One figure of a [FigureStrip]: a small label over a tabular value.
class FigureCell {
  const FigureCell({required this.label, required this.value, this.color});
  final String label;
  final String value;

  /// Colour of the value (e.g. the arrears tone); the ink by default.
  final Color? color;
}

/// Two or three figures on one ruled line, divided by vertical rules (design guide §2.6 `FigureStrip`): an ink rule
/// above, a hairline below, like the totals line of a ledger page.
class FigureStrip extends StatelessWidget {
  const FigureStrip({super.key, required this.cells, this.strong = true});
  final List<FigureCell> cells;

  /// Draw the upper rule in ink (the totals line); a hairline otherwise.
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      Container(height: strong ? 1.5 : 1, color: strong ? cs.onSurface : cs.outlineVariant),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (var i = 0; i < cells.length; i++) ...[
            if (i > 0) VerticalDivider(width: 1, color: cs.outlineVariant),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(i == 0 ? 0 : Space.s8, Space.s8, Space.s8, Space.s8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(cells[i].label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: Space.s2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(cells[i].value, style: AppTheme.tabular(t.titleMedium!).copyWith(color: cells[i].color), maxLines: 1),
                  ),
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

/// The hairline between two ledger rows, inset from the page margin.
class RowRule extends StatelessWidget {
  const RowRule({super.key, this.indent = Space.screen, this.endIndent = Space.screen});
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) => Divider(height: 1, indent: indent, endIndent: endIndent);
}

/// A note in the margin (design guide §2.6 `Notice`): tinted, with the tone as a bar on the leading edge. [dashed]
/// draws a dashed outline for a suggestion that is not a fact yet; [stroke] a solid outline for a tag kind.
class PassbookNote extends StatelessWidget {
  const PassbookNote({super.key, required this.icon, required this.fg, required this.bg, required this.child, this.dashed = false, this.stroke});
  final IconData icon;
  final Color fg;
  final Color bg;
  final Widget child;
  final bool dashed;
  final double? stroke;

  @override
  Widget build(BuildContext context) {
    final body = ClipRRect(
      borderRadius: Radii.brLg,
      child: ColoredBox(
        color: bg,
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (!dashed && stroke == null) Container(width: 4, color: fg),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(Space.s12),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Padding(padding: const EdgeInsets.only(top: 2), child: Icon(icon, color: fg, size: 22)),
                  const SizedBox(width: Space.s12),
                  Expanded(child: child),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
    if (dashed) return CustomPaint(foregroundPainter: DashedRRectPainter(color: fg, radius: Radii.lg, strokeWidth: 1.5), child: body);
    if (stroke != null) {
      return DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(borderRadius: Radii.brLg, border: Border.all(color: fg, width: stroke!)),
        child: body,
      );
    }
    return body;
  }
}
