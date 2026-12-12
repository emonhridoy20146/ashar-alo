import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/status_colors.dart';
import '../../../core/theme/tokens.dart';

/// The building blocks the attendance pages share (design guide §2.6): the head of a page on the paper, the ruled
/// figure strip, a note in the margin and the row skeleton. Presentation only.

/// A page opens with a small kicker (date, month, where it belongs) and a large Anek title on the paper.
class PageHead extends StatelessWidget {
  const PageHead({super.key, required this.kicker, required this.title, this.trailing});
  final String kicker;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.screen, 0, Space.screen, Space.s16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(kicker, style: t.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
            Semantics(header: true, child: Text(title, style: t.headlineLarge)),
          ]),
        ),
        ?trailing,
      ]),
    );
  }
}

/// Two or three figures on one ruled line: an ink rule above, hairlines between and below. No tiles.
class FigureStrip extends StatelessWidget {
  const FigureStrip({super.key, required this.figures});
  final List<({String label, String value})> figures;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(height: 1.5, color: cs.onSurface),
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (var i = 0; i < figures.length; i++) ...[
            if (i > 0) VerticalDivider(width: 1, color: cs.outlineVariant),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(i == 0 ? 0 : Space.s12, Space.s12, Space.s8, Space.s12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(figures[i].label, style: t.bodySmall!.copyWith(color: cs.onSurfaceVariant), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: Space.s2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(figures[i].value, style: AppTheme.tabular(t.titleMedium!), maxLines: 1),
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

/// A note in the margin around any content: tinted, with the tone as a bar on the leading edge (the look of
/// `InfoBanner`, for content that is more than one line of text).
class MarginNote extends StatelessWidget {
  const MarginNote({super.key, required this.tone, required this.child});
  final StatusStyle tone;
  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: Radii.brLg,
        child: ColoredBox(
          color: tone.bg,
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Container(width: 4, color: tone.fg),
              Expanded(child: Padding(padding: const EdgeInsets.all(Space.s12), child: child)),
            ]),
          ),
        ),
      );
}

/// Ledger-row skeletons while a list loads (never a spinner in the middle of a blank page).
class RowSkeletons extends StatelessWidget {
  const RowSkeletons({super.key, this.rows = 3});
  final int rows;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget bar(double w, double h) => Container(width: w, height: h, decoration: BoxDecoration(color: cs.surfaceContainerHigh, borderRadius: Radii.brSm));
    return ExcludeSemantics(
      child: Column(children: [
        for (var i = 0; i < rows; i++) ...[
          if (i > 0) const Divider(height: 1, indent: Space.screen, endIndent: Space.screen),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.screen, vertical: Space.s16),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [bar(160, 16), const SizedBox(height: Space.s8), bar(110, 12)]),
              ),
              bar(64, 20),
            ]),
          ),
        ],
      ]),
    );
  }
}

/// Hairline between ledger rows on the paper.
const rowRule = Divider(height: 1, indent: Space.screen, endIndent: Space.screen);
