import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// The sunrise (design guide §0.3, §2.6): the day's collection as a sun rising along an arc over a horizon line.
/// [ratio] 0 = the sun sits on the horizon at the left, 1 = it has crossed the sky. The one signature graphic of the
/// app; it is drawn once per screen and never used as decoration.
///
/// The arc rises once when the widget appears ([Motion.slow]); with animations off it is drawn at its value at once.
/// [child] is laid out under the arc's crown (the amount). Decorative for TalkBack: the numbers beside it are read.
class SunriseDial extends StatelessWidget {
  const SunriseDial({super.key, required this.ratio, this.child, this.height = 148, this.done = false});

  /// 0…1 of the target; clamped.
  final double ratio;
  final Widget? child;
  final double height;

  /// The target is met: the arc is drawn in the success tone by the caller's choice of [doneColor].
  final bool done;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final b = Theme.of(context).brightness;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final target = ratio.clamp(0.0, 1.0);
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: reduce ? target : 0, end: target),
          duration: reduce ? Duration.zero : Motion.slow,
          curve: Motion.emphasized,
          builder: (context, v, _) => CustomPaint(
            painter: _SunrisePainter(
              ratio: v,
              track: cs.outlineVariant,
              path: done ? cs.primary : Lamp.of(b),
              sun: Lamp.of(b),
              glow: Lamp.tintOf(b),
              horizon: cs.outline,
            ),
            child: child == null ? null : Align(alignment: const Alignment(0, 0.55), child: child),
          ),
        ),
      ),
    );
  }
}

class _SunrisePainter extends CustomPainter {
  _SunrisePainter({required this.ratio, required this.track, required this.path, required this.sun, required this.glow, required this.horizon});
  final double ratio;
  final Color track, path, sun, glow, horizon;

  @override
  void paint(Canvas canvas, Size size) {
    const sunR = 11.0;
    final baseY = size.height - 14;
    // A flat arc: wider than it is tall, so it reads as a sky and leaves room for the amount under it.
    final rx = size.width / 2 - sunR - 6;
    final ry = baseY - sunR - 8;
    final c = Offset(size.width / 2, baseY);
    final rect = Rect.fromCenter(center: c, width: rx * 2, height: ry * 2);

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = track;
    // Dashed sky still ahead.
    const dashes = 44;
    for (var i = 0; i < dashes; i++) {
      final a0 = math.pi + math.pi * (i / dashes);
      if ((i / dashes) < ratio) continue;
      canvas.drawArc(rect, a0, math.pi / dashes * 0.45, false, trackPaint);
    }
    // The path already travelled.
    if (ratio > 0) {
      canvas.drawArc(
        rect,
        math.pi,
        math.pi * ratio,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round
          ..color = path,
      );
    }
    // Horizon.
    canvas.drawLine(Offset(0, baseY), Offset(size.width, baseY), Paint()..color = horizon..strokeWidth = 1.5);
    // Two short furrows under it.
    final furrow = Paint()..color = track..strokeWidth = 1.5..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(size.width * 0.18, baseY + 7), Offset(size.width * 0.82, baseY + 7), furrow);
    canvas.drawLine(Offset(size.width * 0.32, baseY + 13), Offset(size.width * 0.68, baseY + 13), furrow);

    // The sun.
    final a = math.pi + math.pi * ratio;
    final p = Offset(c.dx + rx * math.cos(a), c.dy + ry * math.sin(a));
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, size.width, baseY));
    canvas.drawCircle(p, sunR + 7, Paint()..color = glow);
    canvas.drawCircle(p, sunR, Paint()..color = sun);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SunrisePainter old) => old.ratio != ratio || old.path != path || old.track != track || old.sun != sun;
}
