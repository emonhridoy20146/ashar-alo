import 'package:material_ui/material_ui.dart';

import 'status_colors.dart';

/// Why a customer is marked bad (tokens `status.tag.*`, v1.3). One per tag reason of the contract plus the
/// `legal` severity; [other] is the generic bad colour, also used for a reason code this app does not know.
///
/// Declared strongest first: [absconded] (পলাতক) wins over [legal], which wins over the plain reasons.
enum TagKind {
  absconded('absconded'),
  legal('legal'),
  refusedToPay('refused_to_pay'),
  other('other'),
  fraudSuspected('fraud_suspected'),
  brokenPromise('repeated_broken_promise'),
  planEndedUnpaid('plan_ended_unpaid');

  const TagKind(this.token);

  /// The key under `color.status.tag` in `docs/design-tokens.json` (the contract's reason code, or `legal`).
  final String token;

  /// The strongest kind is drawn heavier: a 2 dp frame and a filled chip (design guide §6 `TagFrame`).
  bool get strong => this == TagKind.absconded;
}

/// `ThemeExtension` with the frame / chip colours of every [TagKind]: `fg` is the frame, the icon and the text
/// on the tint; `bg` is the tint. One red family (absconded → legal → refused → other, darker = harder case;
/// in dark mode more saturated = harder) and three hues the app already uses with the same meaning: magenta
/// (something is fake), violet (promises), orange (the term ran out).
@immutable
class TagColors extends ThemeExtension<TagColors> {
  const TagColors(this._map);

  final Map<TagKind, StatusStyle> _map;

  StatusStyle of(TagKind k) => _map[k]!;

  static const light = TagColors({
    TagKind.absconded: StatusStyle(fg: Color(0xFF7A1712), bg: Color(0xFFF6D5CF)),
    TagKind.legal: StatusStyle(fg: Color(0xFF94201A), bg: Color(0xFFF9DFDA)),
    TagKind.refusedToPay: StatusStyle(fg: Color(0xFFB3261E), bg: Color(0xFFFBE9E5)),
    TagKind.other: StatusStyle(fg: Color(0xFFC4342B), bg: Color(0xFFFCEFEC)),
    TagKind.fraudSuspected: StatusStyle(fg: Color(0xFF8E1F5A), bg: Color(0xFFF8E4EE)),
    TagKind.brokenPromise: StatusStyle(fg: Color(0xFF2F4B8F), bg: Color(0xFFE6ECF8)),
    TagKind.planEndedUnpaid: StatusStyle(fg: Color(0xFF8A3A12), bg: Color(0xFFFBE8DC)),
  });

  static const dark = TagColors({
    TagKind.absconded: StatusStyle(fg: Color(0xFFFF6B5A), bg: Color(0xFF3A1612)),
    TagKind.legal: StatusStyle(fg: Color(0xFFFF8A7A), bg: Color(0xFF3A1612)),
    TagKind.refusedToPay: StatusStyle(fg: Color(0xFFFFB3A8), bg: Color(0xFF3A1612)),
    TagKind.other: StatusStyle(fg: Color(0xFFFFD2CA), bg: Color(0xFF3A1612)),
    TagKind.fraudSuspected: StatusStyle(fg: Color(0xFFF08DBD), bg: Color(0xFF341426)),
    TagKind.brokenPromise: StatusStyle(fg: Color(0xFF9DB6F5), bg: Color(0xFF172444)),
    TagKind.planEndedUnpaid: StatusStyle(fg: Color(0xFFF5A37A), bg: Color(0xFF3A1E10)),
  });

  /// High-contrast mode: fg darkened one step (light theme only), like [StatusColors.highContrast].
  TagColors highContrast() => TagColors({
        for (final e in _map.entries) e.key: StatusStyle(fg: Color.lerp(e.value.fg, const Color(0xFF000000), 0.18)!, bg: e.value.bg),
      });

  @override
  TagColors copyWith({Map<TagKind, StatusStyle>? map}) => TagColors(map ?? _map);

  @override
  TagColors lerp(ThemeExtension<TagColors>? other, double t) {
    if (other is! TagColors) return this;
    return TagColors({
      for (final k in TagKind.values) k: StatusStyle(fg: Color.lerp(of(k).fg, other.of(k).fg, t)!, bg: Color.lerp(of(k).bg, other.of(k).bg, t)!),
    });
  }
}

/// The tone of a quick action's icon circle (tokens `action.*`, v1.3): five tonal containers shared by the
/// Home grid and the Settings rows. A tone goes with a meaning (green = money, amber = time and notices,
/// brand = duty and the office, teal = the field and people, violet = goals), never a rainbow.
enum ActionTone {
  brand,
  teal,
  green,
  violet,
  amber;

  /// The key under `color.action` in `docs/design-tokens.json`.
  String get token => name;
}

/// `ThemeExtension` with the container (`bg`) and icon (`fg`) colour of every [ActionTone].
@immutable
class ActionColors extends ThemeExtension<ActionColors> {
  const ActionColors(this._map);

  final Map<ActionTone, StatusStyle> _map;

  StatusStyle of(ActionTone t) => _map[t]!;

  static const light = ActionColors({
    ActionTone.brand: StatusStyle(fg: Color(0xFF0C4A3B), bg: Color(0xFFDCEFE6)),
    ActionTone.teal: StatusStyle(fg: Color(0xFF0B5F73), bg: Color(0xFFE0F1F4)),
    ActionTone.green: StatusStyle(fg: Color(0xFF1E6B3A), bg: Color(0xFFE4F2E6)),
    ActionTone.violet: StatusStyle(fg: Color(0xFF2F4B8F), bg: Color(0xFFE6ECF8)),
    ActionTone.amber: StatusStyle(fg: Color(0xFF7A4B00), bg: Color(0xFFFBEFD2)),
  });

  static const dark = ActionColors({
    ActionTone.brand: StatusStyle(fg: Color(0xFF7FD1B0), bg: Color(0xFF12301B)),
    ActionTone.teal: StatusStyle(fg: Color(0xFF6FCBE0), bg: Color(0xFF0C2B33)),
    ActionTone.green: StatusStyle(fg: Color(0xFF7BD694), bg: Color(0xFF12301B)),
    ActionTone.violet: StatusStyle(fg: Color(0xFF9DB6F5), bg: Color(0xFF172444)),
    ActionTone.amber: StatusStyle(fg: Color(0xFFF5C26B), bg: Color(0xFF33260A)),
  });

  @override
  ActionColors copyWith({Map<ActionTone, StatusStyle>? map}) => ActionColors(map ?? _map);

  @override
  ActionColors lerp(ThemeExtension<ActionColors>? other, double t) {
    if (other is! ActionColors) return this;
    return ActionColors({
      for (final a in ActionTone.values) a: StatusStyle(fg: Color.lerp(of(a).fg, other.of(a).fg, t)!, bg: Color.lerp(of(a).bg, other.of(a).bg, t)!),
    });
  }
}

extension TagThemeX on BuildContext {
  TagColors get tagColors => Theme.of(this).extension<TagColors>() ?? TagColors.light;
  ActionColors get actionColors => Theme.of(this).extension<ActionColors>() ?? ActionColors.light;
}
