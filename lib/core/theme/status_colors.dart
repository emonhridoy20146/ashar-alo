import 'package:material_ui/material_ui.dart';

/// Customer / item statuses with token colours. Never mapped onto M3 roles.
enum AppStatus {
  overdue,
  dueToday,
  promised,
  current,
  paid,
  badSuggested,
  tagged,
  pending,
  mock,

  /// v1.4 (FR-M-085): an invoice returned in the ERP, and the "returned product customer" marker. Shown, never counted.
  returned,
}

@immutable
class StatusStyle {
  const StatusStyle({required this.fg, required this.bg, this.dashed = false});
  final Color fg;
  final Color bg;

  /// `badSuggested` uses a dashed border (it is only a suggestion).
  final bool dashed;
}

/// `ThemeExtension` carrying status fg/bg per brightness (tokens §2).
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors(this._map);

  final Map<AppStatus, StatusStyle> _map;

  StatusStyle of(AppStatus s) => _map[s]!;

  static const light = StatusColors({
    AppStatus.overdue: StatusStyle(fg: Color(0xFFB3261E), bg: Color(0xFFFBE9E5)),
    AppStatus.dueToday: StatusStyle(fg: Color(0xFF7A4B00), bg: Color(0xFFFBEFD2)),
    AppStatus.promised: StatusStyle(fg: Color(0xFF2F4B8F), bg: Color(0xFFE6ECF8)),
    AppStatus.current: StatusStyle(fg: Color(0xFF0F5B48), bg: Color(0xFFEEF7F2)),
    AppStatus.paid: StatusStyle(fg: Color(0xFF1E6B3A), bg: Color(0xFFE4F2E6)),
    AppStatus.badSuggested:
        StatusStyle(fg: Color(0xFF8A3A12), bg: Color(0xFFFBE8DC), dashed: true),
    AppStatus.tagged: StatusStyle(fg: Color(0xFFFFFFFF), bg: Color(0xFF7A1712)),
    AppStatus.pending: StatusStyle(fg: Color(0xFF5B5445), bg: Color(0xFFEFE9DB)),
    AppStatus.mock: StatusStyle(fg: Color(0xFF8E1F5A), bg: Color(0xFFF8E4EE)),
    AppStatus.returned: StatusStyle(fg: Color(0xFF0B5F73), bg: Color(0xFFE0F1F4)),
  });

  static const dark = StatusColors({
    AppStatus.overdue: StatusStyle(fg: Color(0xFFFF8A7A), bg: Color(0xFF3A1612)),
    AppStatus.dueToday: StatusStyle(fg: Color(0xFFF5C26B), bg: Color(0xFF33260A)),
    AppStatus.promised: StatusStyle(fg: Color(0xFF9DB6F5), bg: Color(0xFF172444)),
    AppStatus.current: StatusStyle(fg: Color(0xFF7FD1B0), bg: Color(0xFF10261F)),
    AppStatus.paid: StatusStyle(fg: Color(0xFF7BD694), bg: Color(0xFF12301B)),
    AppStatus.badSuggested:
        StatusStyle(fg: Color(0xFFF5A37A), bg: Color(0xFF3A1E10), dashed: true),
    AppStatus.tagged: StatusStyle(fg: Color(0xFFFFFFFF), bg: Color(0xFFB3261E)),
    AppStatus.pending: StatusStyle(fg: Color(0xFFCFC7B2), bg: Color(0xFF2B2A22)),
    AppStatus.mock: StatusStyle(fg: Color(0xFFF08DBD), bg: Color(0xFF341426)),
    AppStatus.returned: StatusStyle(fg: Color(0xFF6FCBE0), bg: Color(0xFF0C2B33)),
  });

  /// High-contrast mode: status fg darkened one step (light theme only).
  StatusColors highContrast() => StatusColors({
        for (final e in _map.entries)
          e.key: StatusStyle(
            fg: e.key == AppStatus.tagged
                ? e.value.fg
                : Color.lerp(e.value.fg, const Color(0xFF000000), 0.18)!,
            bg: e.value.bg,
            dashed: e.value.dashed,
          ),
      });

  @override
  StatusColors copyWith({Map<AppStatus, StatusStyle>? map}) =>
      StatusColors(map ?? _map);

  @override
  StatusColors lerp(ThemeExtension<StatusColors>? other, double t) {
    if (other is! StatusColors) return this;
    return StatusColors({
      for (final s in AppStatus.values)
        s: StatusStyle(
          fg: Color.lerp(of(s).fg, other.of(s).fg, t)!,
          bg: Color.lerp(of(s).bg, other.of(s).bg, t)!,
          dashed: t < 0.5 ? of(s).dashed : other.of(s).dashed,
        ),
    });
  }
}

/// Semantic colours (success / warning / danger / info).
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  const SemanticColors({
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
  });

  final StatusStyle success;
  final StatusStyle warning;
  final StatusStyle danger;
  final StatusStyle info;

  static const light = SemanticColors(
    success: StatusStyle(fg: Color(0xFF1E6B3A), bg: Color(0xFFE4F2E6)),
    warning: StatusStyle(fg: Color(0xFF7A4B00), bg: Color(0xFFFBEFD2)),
    danger: StatusStyle(fg: Color(0xFFB3261E), bg: Color(0xFFFBE9E5)),
    info: StatusStyle(fg: Color(0xFF0B5F73), bg: Color(0xFFE0F1F4)),
  );

  static const dark = SemanticColors(
    success: StatusStyle(fg: Color(0xFF7BD694), bg: Color(0xFF12301B)),
    warning: StatusStyle(fg: Color(0xFFF5C26B), bg: Color(0xFF33260A)),
    danger: StatusStyle(fg: Color(0xFFFF8A7A), bg: Color(0xFF3A1612)),
    info: StatusStyle(fg: Color(0xFF6FCBE0), bg: Color(0xFF0C2B33)),
  );

  @override
  SemanticColors copyWith() => this;

  @override
  SemanticColors lerp(ThemeExtension<SemanticColors>? other, double t) =>
      t < 0.5 ? this : (other as SemanticColors? ?? this);
}

extension AppThemeX on BuildContext {
  StatusColors get statusColors =>
      Theme.of(this).extension<StatusColors>() ?? StatusColors.light;
  SemanticColors get semanticColors =>
      Theme.of(this).extension<SemanticColors>() ?? SemanticColors.light;
}
