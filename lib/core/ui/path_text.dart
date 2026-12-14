import 'package:material_ui/material_ui.dart';

import '../theme/alo_icons.dart';

/// Text whose "→" steps (a settings path such as "সেটিংস → অ্যাপস → আশার আলো") are drawn as the AloIcons arrow:
/// the app's fonts (Anek Bangla, Hind Siliguri) have no "→" glyph, so the plain character would depend on a system
/// fallback font (and shows as a box where there is none). The arrow is sized to the text and read by TalkBack as
/// the same words around it (the icon itself is not announced).
class PathText extends StatelessWidget {
  const PathText(this.text, {super.key, this.style, this.textAlign});

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  static const arrow = '→';

  @override
  Widget build(BuildContext context) {
    if (!text.contains(arrow)) return Text(text, style: style, textAlign: textAlign);
    final base = DefaultTextStyle.of(context).style.merge(style);
    final size = (base.fontSize ?? 16) * 0.95;
    final parts = text.split(arrow);
    return Semantics(
      label: parts.map((p) => p.trim()).join(', '),
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          style: style,
          children: [
            for (final (i, p) in parts.indexed) ...[
              if (i > 0)
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Icon(AloIcons.arrow_forward_rounded, size: size, color: base.color),
                ),
              TextSpan(text: p),
            ],
          ],
        ),
        textAlign: textAlign,
      ),
    );
  }
}
