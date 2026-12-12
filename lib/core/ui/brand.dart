import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';

/// The Ashar Alo mark (design guide §1): a marigold half-sun rising over a pine horizon with two field furrows,
/// drawn in code. [size] is its height and width. On a dark or pine ground pass [onDark].
class AloMark extends StatelessWidget {
  const AloMark({super.key, this.size = 48, this.onDark});
  final double size;
  final bool? onDark;

  @override
  Widget build(BuildContext context) {
    final dark = onDark ?? Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _MarkPainter(sun: dark ? Lamp.dark : Lamp.light, ink: dark ? DarkTokens.primary : Brand.c600)),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.sun, required this.ink});
  final Color sun, ink;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final horizon = h * 0.62;
    final stroke = w * 0.075;
    final line = Paint()
      ..color = ink
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    // Half sun.
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, w, horizon - stroke * 0.9));
    canvas.drawCircle(Offset(w / 2, horizon), w * 0.27, Paint()..color = sun);
    canvas.restore();
    // Three rays.
    final ray = Paint()
      ..color = sun
      ..strokeWidth = stroke * 0.85
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w / 2, h * 0.08), Offset(w / 2, h * 0.19), ray);
    canvas.drawLine(Offset(w * 0.17, h * 0.26), Offset(w * 0.25, h * 0.33), ray);
    canvas.drawLine(Offset(w * 0.83, h * 0.26), Offset(w * 0.75, h * 0.33), ray);
    // Horizon and furrows.
    canvas.drawLine(Offset(w * 0.06, horizon), Offset(w * 0.94, horizon), line);
    canvas.drawLine(Offset(w * 0.2, horizon + h * 0.14), Offset(w * 0.8, horizon + h * 0.14), line);
    canvas.drawLine(Offset(w * 0.34, horizon + h * 0.28), Offset(w * 0.66, horizon + h * 0.28), line);
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.sun != sun || old.ink != ink;
}

/// Mark + wordmark: the sun mark and the company name ([AppLocalizations.appName]) in Anek Bangla 700, on one line.
/// [size] is the lockup's height. The name never wraps and is scaled down to fit the width it is given (320 dp, font
/// scale 1.3). [inverted] = on a pine or dark ground. TalkBack reads the name.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 56, this.inverted = false});
  final double size;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final dark = inverted || Theme.of(context).brightness == Brightness.dark;
    final fg = dark ? Neutral.c0 : Brand.c700;
    final name = AppLocalizations.of(context).appName;
    return Semantics(
      label: name,
      excludeSemantics: true,
      child: SizedBox(
        key: const Key('brand-wordmark'),
        height: size,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            AloMark(size: size, onDark: dark),
            SizedBox(width: size * 0.2),
            Text(
              name,
              maxLines: 1,
              softWrap: false,
              textScaler: TextScaler.noScaling,
              style: TextStyle(fontFamily: AppTheme.displayFamily, fontFamilyFallback: AppTheme.fontFallback, fontWeight: FontWeight.w700, fontSize: size * 0.5, height: 1.25, color: fg),
            ),
          ]),
        ),
      ),
    );
  }
}

/// The opening of an auth / onboarding screen: the lockup, a large Anek headline and one line under it, straight on
/// the paper. No colour block, no gradient (design guide §4.0).
class BrandHero extends StatelessWidget {
  const BrandHero({super.key, required this.title, this.subtitle, this.height = 260, this.child});
  final String title;
  final String? subtitle;

  /// Kept for callers; the header takes the height its text needs.
  final double height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.s24, Space.s32, Space.s24, Space.s24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const BrandMark(size: 44),
          const SizedBox(height: Space.s40),
          Semantics(header: true, child: Text(title, style: t.headlineLarge)),
          if (subtitle != null) ...[
            const SizedBox(height: Space.s8),
            Text(subtitle!, style: t.bodyLarge!.copyWith(color: cs.onSurfaceVariant)),
          ],
          ?child,
        ]),
      ),
    );
  }
}
